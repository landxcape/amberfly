import 'package:permission_handler/permission_handler.dart';

abstract interface class PermissionService {
  Future<void> openSettings();
}

class PermissionServiceImpl implements PermissionService {
  @override
  Future<void> openSettings() async {
    await openAppSettings();
  }
}
