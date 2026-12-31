import 'dart:convert';

import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/constants/storage_keys.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/features/categories/domain/entities/category_entity.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

abstract interface class CategoriesLocalDataSource {
  Future<List<CategoryEntity>> getCategories();
  Future<bool> hasLocalCategories();
  Future<List<CategoryEntity>> upsertRemoteCategories(List<Map<String, dynamic>> items);
  Future<CategoryEntity?> upsertRemoteCategory(
    Map<String, dynamic> item, {
    bool clearPendingUpdate = false,
  });
  Future<CategoryEntity> createOfflineCategory({
    required String name,
    String? color,
    String? notes,
    String? iconKey,
  });
  Future<void> saveCategoryIcon({
    required String id,
    required String? iconKey,
  });
  Future<CategoryEntity> updateLocalCategory({
    required String id,
    required String name,
    String? color,
    String? notes,
    String? iconKey,
  });
  Future<bool> hasPendingCategoryCreate(String id);
  Future<void> queueCategoryUpdate({
    required String id,
    required String name,
    String? color,
    String? notes,
  });
}

class CategoriesLocalDataSourceImpl implements CategoriesLocalDataSource {
  const CategoriesLocalDataSourceImpl(
    this._db,
    this._uuid,
  );

  final AppDatabase _db;
  final Uuid _uuid;

  @override
  Future<bool> hasLocalCategories() async {
    final row = await (_db.select(_db.categories)..limit(1)).getSingleOrNull();
    return row != null;
  }

  @override
  Future<List<CategoryEntity>> getCategories() async {
    final rows = await (_db.select(_db.categories)
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .get();
    final pendingRows = await (_db.select(_db.syncQueue)
          ..where(
            (t) =>
                t.entityType.equals(SyncEntityTypes.category) &
                t.status.isNotValue(SyncQueueStatus.completed),
          ))
        .get();

    final pendingIds = pendingRows.map((r) => r.entityLocalId).toSet();

    final txRows = await (_db.select(_db.transactions)
          ..where((t) => t.isDeleted.equals(false) & t.categoryId.isNotNull()))
        .get();
    final expenseIds = <String>{};
    final incomeIds = <String>{};
    final transferIds = <String>{};
    for (final tx in txRows) {
      final cid = tx.categoryId;
      if (cid == null || cid.isEmpty) continue;
      switch (tx.type) {
        case TransactionTypes.withdrawal:
          expenseIds.add(cid);
        case TransactionTypes.deposit:
          incomeIds.add(cid);
        case TransactionTypes.transfer:
          transferIds.add(cid);
      }
    }

    final iconMap = await _readIconMap();

    final entities = rows
        .map(
          (row) => CategoryEntity(
            id: row.id,
            name: row.name,
            color: row.color,
            notes: row.notes,
            iconKey: iconMap[row.id],
            updatedAt: row.updatedAt,
            isPendingSync: pendingIds.contains(row.id),
            usedForExpense: expenseIds.contains(row.id),
            usedForIncome: incomeIds.contains(row.id),
            usedForTransfer: transferIds.contains(row.id),
          ),
        )
        .toList();

    entities.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    return entities;
  }

  @override
  Future<List<CategoryEntity>> upsertRemoteCategories(List<Map<String, dynamic>> items) async {
    final now = DateTime.now().toUtc();
    await _db.transaction(() async {
      for (final item in items) {
        final companion = parseFireflyCategory(item, syncedAt: now);
        if (companion == null) continue;
        await _db.into(_db.categories).insertOnConflictUpdate(companion);
      }
    });
    return getCategories();
  }

  @override
  Future<CategoryEntity?> upsertRemoteCategory(
    Map<String, dynamic> item, {
    bool clearPendingUpdate = false,
  }) async {
    final now = DateTime.now().toUtc();
    final companion = parseFireflyCategory(item, syncedAt: now);
    if (companion == null) return null;

    await _db.transaction(() async {
      await _db.into(_db.categories).insertOnConflictUpdate(companion);
      if (clearPendingUpdate) {
        await (_db.delete(_db.syncQueue)
              ..where(
                (t) =>
                    t.entityType.equals(SyncEntityTypes.category) &
                    t.entityLocalId.equals(companion.id.value) &
                    t.operation.equals(SyncStates.pendingUpdate) &
                    t.status.isNotValue(SyncQueueStatus.completed),
              ))
            .go();
      }
    });
    final iconMap = await _readIconMap();
    return CategoryEntity(
      id: companion.id.value,
      name: companion.name.value,
      color: companion.color.value,
      notes: companion.notes.value,
      iconKey: iconMap[companion.id.value],
      updatedAt: companion.updatedAt.value,
      isPendingSync: false,
    );
  }

  @override
  Future<CategoryEntity> createOfflineCategory({
    required String name,
    String? color,
    String? notes,
    String? iconKey,
  }) async {
    final now = DateTime.now().toUtc();
    final localId = _uuid.v4();
    final normalizedName = FireflyTextUtils.clampCategoryName(name);
    final normalizedColor = FireflyTextUtils.normalizeCategoryColor(color);
    final clampedNotes =
        notes != null ? FireflyTextUtils.clampCategoryNotes(notes) : '';
    final normalizedNotes = clampedNotes.isNotEmpty ? clampedNotes : null;
    final normalizedIconKey = iconKey != null && iconKey.trim().isNotEmpty
        ? iconKey.trim().toLowerCase()
        : null;

    // Never include local-only iconKey in the Firefly III sync payload.
    final payload = <String, dynamic>{
      'name': normalizedName,
      'color': ?normalizedColor,
      'notes': ?normalizedNotes,
    };

    await _db.transaction(() async {
      await _db.into(_db.categories).insert(
            CategoriesCompanion(
              id: Value(localId),
              name: Value(normalizedName),
              color: Value(normalizedColor),
              notes: Value(normalizedNotes),
              updatedAt: Value(now.toIso8601String()),
            ),
          );

      await _db.into(_db.syncQueue).insert(
            SyncQueueCompanion(
              id: Value(_uuid.v4()),
              entityType: const Value(SyncEntityTypes.category),
              entityLocalId: Value(localId),
              operation: const Value(SyncStates.pendingCreate),
              payloadJson: Value(jsonEncode(payload)),
              status: const Value(SyncQueueStatus.pending),
              createdAt: Value(now),
              updatedAt: Value(now),
            ),
          );

      if (normalizedIconKey != null) {
        await _writeIconKey(localId, normalizedIconKey);
      }
    });

    return CategoryEntity(
      id: localId,
      name: normalizedName,
      color: normalizedColor,
      notes: normalizedNotes,
      iconKey: normalizedIconKey,
      updatedAt: now.toIso8601String(),
      isPendingSync: true,
    );
  }

  @override
  Future<void> saveCategoryIcon({
    required String id,
    required String? iconKey,
  }) async {
    await _writeIconKey(id, iconKey);
  }

  @override
  Future<CategoryEntity> updateLocalCategory({
    required String id,
    required String name,
    String? color,
    String? notes,
    String? iconKey,
  }) async {
    final now = DateTime.now().toUtc();
    final normalizedName = FireflyTextUtils.clampCategoryName(name);
    final normalizedColor = FireflyTextUtils.normalizeCategoryColor(color);
    final clampedNotes =
        notes != null ? FireflyTextUtils.clampCategoryNotes(notes) : '';
    final normalizedNotes = clampedNotes.isNotEmpty ? clampedNotes : null;
    final normalizedIconKey = iconKey != null && iconKey.trim().isNotEmpty
        ? iconKey.trim().toLowerCase()
        : null;

    await _db.transaction(() async {
      await (_db.update(_db.categories)..where((t) => t.id.equals(id))).write(
        CategoriesCompanion(
          name: Value(normalizedName),
          color: Value(normalizedColor),
          notes: Value(normalizedNotes),
          updatedAt: Value(now.toIso8601String()),
        ),
      );
      await _writeIconKey(id, normalizedIconKey);

      // Keep any queued pendingCreate/pendingUpdate payload in sync with local edits (no iconKey).
      final payload = <String, dynamic>{
        'name': normalizedName,
        'color': ?normalizedColor,
        'notes': ?normalizedNotes,
      };
      await (_db.update(_db.syncQueue)
            ..where(
              (t) =>
                  t.entityType.equals(SyncEntityTypes.category) &
                  t.entityLocalId.equals(id) &
                  (t.operation.equals(SyncStates.pendingCreate) |
                      t.operation.equals(SyncStates.pendingUpdate)) &
                  t.status.isNotValue(SyncQueueStatus.completed),
            ))
          .write(
        SyncQueueCompanion(
          payloadJson: Value(jsonEncode(payload)),
          updatedAt: Value(now),
        ),
      );
    });

    final all = await getCategories();
    return all.firstWhere(
      (c) => c.id == id,
      orElse: () => CategoryEntity(
        id: id,
        name: normalizedName,
        color: normalizedColor,
        notes: normalizedNotes,
        iconKey: normalizedIconKey,
        updatedAt: now.toIso8601String(),
      ),
    );
  }

  @override
  Future<bool> hasPendingCategoryCreate(String id) async {
    final row = await (_db.select(_db.syncQueue)
          ..where(
            (t) =>
                t.entityType.equals(SyncEntityTypes.category) &
                t.entityLocalId.equals(id) &
                t.operation.equals(SyncStates.pendingCreate) &
                t.status.isNotValue(SyncQueueStatus.completed),
          )
          ..limit(1))
        .getSingleOrNull();
    return row != null;
  }

  @override
  Future<void> queueCategoryUpdate({
    required String id,
    required String name,
    String? color,
    String? notes,
  }) async {
    final now = DateTime.now().toUtc();
    final normalizedName = FireflyTextUtils.clampCategoryName(name);
    final normalizedColor = FireflyTextUtils.normalizeCategoryColor(color);
    final clampedNotes =
        notes != null ? FireflyTextUtils.clampCategoryNotes(notes) : '';
    final normalizedNotes = clampedNotes.isNotEmpty ? clampedNotes : null;
    final payloadJson = jsonEncode(<String, dynamic>{
      'name': normalizedName,
      'color': ?normalizedColor,
      'notes': ?normalizedNotes,
    });

    await _db.transaction(() async {
      final existing = await (_db.select(_db.syncQueue)
            ..where(
              (t) =>
                  t.entityType.equals(SyncEntityTypes.category) &
                  t.entityLocalId.equals(id) &
                  t.operation.equals(SyncStates.pendingUpdate) &
                  t.status.isNotValue(SyncQueueStatus.completed),
            )
            ..limit(1))
          .getSingleOrNull();

      if (existing != null) {
        await (_db.update(_db.syncQueue)
              ..where((t) => t.id.equals(existing.id)))
            .write(
          SyncQueueCompanion(
            payloadJson: Value(payloadJson),
            remoteId: Value(id),
            status: const Value(SyncQueueStatus.pending),
            lastError: const Value(null),
            updatedAt: Value(now),
          ),
        );
        return;
      }

      await _db.into(_db.syncQueue).insert(
            SyncQueueCompanion(
              id: Value(_uuid.v4()),
              entityType: const Value(SyncEntityTypes.category),
              entityLocalId: Value(id),
              operation: const Value(SyncStates.pendingUpdate),
              remoteId: Value(id),
              payloadJson: Value(payloadJson),
              status: const Value(SyncQueueStatus.pending),
              createdAt: Value(now),
              updatedAt: Value(now),
            ),
          );
    });
  }

  Future<Map<String, String>> _readIconMap() async {
    final row = await (_db.select(_db.appSettings)
          ..where((t) => t.key.equals(StorageKeys.categoryIconsJson)))
        .getSingleOrNull();
    if (row == null || row.value.trim().isEmpty) return <String, String>{};
    try {
      final decoded = jsonDecode(row.value);
      if (decoded is! Map) return <String, String>{};
      final result = <String, String>{};
      for (final entry in decoded.entries) {
        final k = entry.key?.toString().trim();
        final v = entry.value?.toString().trim().toLowerCase();
        if (k != null && k.isNotEmpty && v != null && v.isNotEmpty) {
          result[k] = v;
        }
      }
      return result;
    } on FormatException {
      return <String, String>{};
    }
  }

  Future<void> _writeIconKey(String categoryId, String? iconKey) async {
    final map = await _readIconMap();
    final normalized = iconKey?.trim().toLowerCase();
    if (normalized == null || normalized.isEmpty) {
      map.remove(categoryId);
    } else {
      map[categoryId] = normalized;
    }
    await _db.into(_db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion(
            key: const Value(StorageKeys.categoryIconsJson),
            value: Value(jsonEncode(map)),
            updatedAt: Value(DateTime.now().toUtc()),
          ),
        );
  }

  /// Parses a Firefly III v6.7.8 CategoryRead JSON object into a Drift companion.
  static CategoriesCompanion? parseFireflyCategory(
    Map<String, dynamic> item, {
    required DateTime syncedAt,
  }) {
    final id = _asNonEmptyString(item['id']);
    final rawAttributes = item['attributes'];
    if (id == null || rawAttributes is! Map) return null;

    final attrs = Map<String, dynamic>.from(rawAttributes);
    final name = _asNonEmptyString(attrs['name']);
    if (name == null) return null;

    return CategoriesCompanion(
      id: Value(id),
      name: Value(name),
      color: Value(_asString(attrs['color'])),
      notes: Value(_asString(attrs['notes'])),
      objectHasCurrencySetting: Value(_asBool(attrs['object_has_currency_setting']) ?? false),
      primaryCurrencyCode: Value(_asString(attrs['primary_currency_code'])),
      primaryCurrencySymbol: Value(_asString(attrs['primary_currency_symbol'])),
      primaryCurrencyDecimalPlaces: Value(_asInt(attrs['primary_currency_decimal_places'])),
      updatedAt: Value(_asString(attrs['updated_at'])),
      syncedAt: Value(syncedAt),
    );
  }

  static String? _asString(Object? value) {
    if (value == null) return null;
    if (value is String) return value;
    return value.toString();
  }

  static String? _asNonEmptyString(Object? value) {
    final s = _asString(value)?.trim();
    if (s == null || s.isEmpty) return null;
    return s;
  }

  static bool? _asBool(Object? value) {
    if (value is bool) return value;
    if (value is int) return value != 0;
    if (value is String) {
      final lower = value.toLowerCase();
      if (lower == 'true' || lower == '1') return true;
      if (lower == 'false' || lower == '0') return false;
    }
    return null;
  }

  static int? _asInt(Object? value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }
}
