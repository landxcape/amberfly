import 'package:amberfly/core/network/api_client.dart';
import 'package:amberfly/core/network/firefly_api_service.dart';
import 'package:amberfly/core/network/network_info.dart';
import 'package:amberfly/core/network/network_info_impl.dart';
import 'package:amberfly/core/storage/app_database.dart';
import 'package:amberfly/core/storage/secure_storage.dart';
import 'package:amberfly/core/storage/secure_storage_impl.dart';
import 'package:amberfly/core/utils/permission_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:uuid/uuid.dart';

class CoreModule {
  static Future<void> init(GetIt sl) async {
    sl.registerLazySingleton<AppDatabase>(
      AppDatabase.new,
      dispose: (db) => db.close(),
    );

    sl.registerLazySingleton<Uuid>(Uuid.new);

    sl.registerLazySingleton<NetworkInfo>(
      () => NetworkInfoImpl(
        InternetConnection(),
        secureStorage: sl<SecureStorage>(),
      ),
    );

    sl.registerLazySingleton<SecureStorage>(
      () => const SecureStorageImpl(FlutterSecureStorage()),
    );

    sl.registerLazySingleton<PermissionService>(
      PermissionServiceImpl.new,
    );

    sl.registerLazySingleton<Dio>(
      () => ApiClient.create(sl<SecureStorage>()),
      dispose: (client) => client.close(),
    );

    sl.registerLazySingleton<FireflyApiService>(
      () => FireflyApiService(sl<Dio>()),
    );
  }
}
