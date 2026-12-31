import 'package:amberfly/core/constants/domain_constants.dart';
import 'package:amberfly/core/error/app_error.dart';
import 'package:amberfly/core/error/error_handler.dart';
import 'package:amberfly/core/network/network_info.dart';
import 'package:amberfly/core/types/typedefs.dart';
import 'package:amberfly/features/categories/data/data_sources/local_data_sources/categories_local_data_source.dart';
import 'package:amberfly/features/categories/data/data_sources/remote_data_sources/categories_remote_data_source.dart';
import 'package:amberfly/features/categories/domain/entities/category_entity.dart';
import 'package:amberfly/features/categories/domain/repositories/categories_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:repository_kit/repository_kit.dart';

class CategoriesRepositoryImpl
    with RKitRepository<List<CategoryEntity>, List<Map<String, dynamic>>>
    implements CategoriesRepository {
  CategoriesRepositoryImpl(
    this._remoteDataSource,
    this._localDataSource,
    this._networkInfo,
  );

  final CategoriesRemoteDataSource _remoteDataSource;
  final CategoriesLocalDataSource _localDataSource;
  final NetworkInfo _networkInfo;

  @override
  Future<List<CategoryEntity>?> load() async {
    final hasAny = await _localDataSource.hasLocalCategories();
    if (!hasAny) return null;
    return _localDataSource.getCategories();
  }

  @override
  Future<List<Map<String, dynamic>>> fetch() => _remoteDataSource.fetchAllCategories();

  @override
  Future<List<CategoryEntity>> persist(List<Map<String, dynamic>> response) {
    return _localDataSource.upsertRemoteCategories(response);
  }

  @override
  Future<Result<List<CategoryEntity>>> getCategories() {
    return ErrorHandler.guard(() => _localDataSource.getCategories());
  }

  @override
  Future<Result<List<CategoryEntity>>> refreshCategories() async {
    final connected = await _networkInfo.isConnected;
    if (!connected) {
      return const Left(AppError.network('No internet connection. Showing cached categories.'));
    }
    return ErrorHandler.guard(() async {
      final items = await _remoteDataSource.fetchAllCategories();
      return _localDataSource.upsertRemoteCategories(items);
    });
  }

  @override
  Future<Result<CategoryEntity>> createCategory({
    required String name,
    String? color,
    String? notes,
    String? iconKey,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      return const Left(AppError.validation('Category name is required.'));
    }
    if (trimmedName.length > FireflyTextUtils.maxCategoryNameLength) {
      return const Left(
        AppError.validation(
          'Category name must be ${FireflyTextUtils.maxCategoryNameLength} characters or fewer.',
        ),
      );
    }
    if ((notes?.trim().length ?? 0) > FireflyTextUtils.maxCategoryNotesLength) {
      return const Left(
        AppError.validation(
          'Category notes must be ${FireflyTextUtils.maxCategoryNotesLength} characters or fewer.',
        ),
      );
    }

    final normalizedIconKey = _normalizeIconKey(iconKey);
    final connected = await _networkInfo.isConnected;
    if (!connected) {
      return ErrorHandler.guard(
        () => _localDataSource.createOfflineCategory(
          name: trimmedName,
          color: color,
          notes: notes,
          iconKey: normalizedIconKey,
        ),
      );
    }

    final remoteResult = await ErrorHandler.guard(
      () async {
        final created = await _remoteDataSource.createCategory(
          name: trimmedName,
          color: color,
          notes: notes,
        );
        final saved = await _localDataSource.upsertRemoteCategory(created);
        if (saved == null) {
          throw const FormatException('Invalid category response from server.');
        }
        if (normalizedIconKey != null) {
          await _localDataSource.saveCategoryIcon(
            id: saved.id,
            iconKey: normalizedIconKey,
          );
          return saved.copyWith(iconKey: normalizedIconKey);
        }
        return saved;
      },
    );

    return remoteResult.fold(
      (error) async {
        if (error.isOfflineOrTransient) {
          return ErrorHandler.guard(
            () => _localDataSource.createOfflineCategory(
              name: trimmedName,
              color: color,
              notes: notes,
              iconKey: normalizedIconKey,
            ),
          );
        }
        return Left(error);
      },
      Right.new,
    );
  }

  @override
  Future<Result<({CategoryEntity category, bool syncedRemote})>> updateCategory({
    required String id,
    required String name,
    String? color,
    String? notes,
    String? iconKey,
    bool syncRemote = true,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      return const Left(AppError.validation('Category name is required.'));
    }
    if (trimmedName.length > FireflyTextUtils.maxCategoryNameLength) {
      return const Left(
        AppError.validation(
          'Category name must be ${FireflyTextUtils.maxCategoryNameLength} characters or fewer.',
        ),
      );
    }
    if ((notes?.trim().length ?? 0) > FireflyTextUtils.maxCategoryNotesLength) {
      return const Left(
        AppError.validation(
          'Category notes must be ${FireflyTextUtils.maxCategoryNotesLength} characters or fewer.',
        ),
      );
    }

    final normalizedIconKey = _normalizeIconKey(iconKey);
    final localResult = await ErrorHandler.guard(
      () => _localDataSource.updateLocalCategory(
        id: id,
        name: trimmedName,
        color: color,
        notes: notes,
        iconKey: normalizedIconKey,
      ),
    );

    final localCategory = localResult.fold((_) => null, (c) => c);
    if (localCategory == null) {
      return localResult.fold(
        Left.new,
        (c) => Right((category: c, syncedRemote: false)),
      );
    }

    if (!syncRemote) {
      return Right((category: localCategory, syncedRemote: false));
    }

    // Never PUT a local UUID that has not been created on Firefly III yet.
    final pendingCreateResult = await ErrorHandler.guard(
      () => _localDataSource.hasPendingCategoryCreate(id),
    );
    final hasPendingCreate = pendingCreateResult.fold((_) => null, (v) => v);
    if (hasPendingCreate == null) {
      return pendingCreateResult.fold(
        Left.new,
        (_) => Right((category: localCategory, syncedRemote: false)),
      );
    }
    if (hasPendingCreate) {
      return Right((category: localCategory, syncedRemote: false));
    }

    final connected = await _networkInfo.isConnected;
    if (!connected) {
      return ErrorHandler.guard(() async {
        await _localDataSource.queueCategoryUpdate(
          id: id,
          name: trimmedName,
          color: color,
          notes: notes,
        );
        return (
          category: localCategory.copyWith(isPendingSync: true),
          syncedRemote: false,
        );
      });
    }

    final remoteResult = await ErrorHandler.guard(
      () async {
        final updated = await _remoteDataSource.updateCategory(
          id: id,
          name: trimmedName,
          color: color,
          notes: notes,
        );
        final saved = await _localDataSource.upsertRemoteCategory(
          updated,
          clearPendingUpdate: true,
        );
        if (saved == null) {
          throw const FormatException('Invalid category response from server.');
        }
        return saved.copyWith(
          iconKey: normalizedIconKey,
          usedForExpense: localCategory.usedForExpense,
          usedForIncome: localCategory.usedForIncome,
          usedForTransfer: localCategory.usedForTransfer,
        );
      },
    );

    return remoteResult.fold(
      (error) async {
        if (error.isOfflineOrTransient) {
          return ErrorHandler.guard(() async {
            await _localDataSource.queueCategoryUpdate(
              id: id,
              name: trimmedName,
              color: color,
              notes: notes,
            );
            return (
              category: localCategory.copyWith(isPendingSync: true),
              syncedRemote: false,
            );
          });
        }
        return Left(error);
      },
      (saved) => Right((category: saved, syncedRemote: true)),
    );
  }

  static String? _normalizeIconKey(String? iconKey) {
    final trimmed = iconKey?.trim().toLowerCase();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }
}
