import 'package:amberfly/features/settings/di/settings_di.dart';
import 'package:amberfly/features/backup/di/backup_di.dart';
import 'package:amberfly/features/sync/di/sync_di.dart';
import 'package:amberfly/features/transactions/di/transactions_di.dart';
import 'package:amberfly/features/categories/di/categories_di.dart';
import 'package:amberfly/features/accounts/di/accounts_di.dart';
import 'package:amberfly/features/analysis/di/analysis_di.dart';
import 'package:amberfly/features/connection/di/connection_di.dart';
import 'package:get_it/get_it.dart';
import 'package:amberfly/core/di/modules/core_module.dart';

final sl = GetIt.instance;

Future<void> configureDependencies() async {
  // --- Core ---
  await CoreModule.init(sl);

  // --- Features ---
  ConnectionDI.init(sl);
  AccountsDI.init(sl);
  AnalysisDI.init(sl);
  CategoriesDI.init(sl);
  TransactionsDI.init(sl);
  SyncDI.init(sl);
  BackupDI.init(sl);
  SettingsDI.init(sl);
}

/// Resets all DI registrations and re-runs the initialization sequence.
/// Use this for deep state resets (e.g., User Logout, Kiosk un-assign).
Future<void> resetDependencies() async {
  await sl.reset();
  await configureDependencies();
}
