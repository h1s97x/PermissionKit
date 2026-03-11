import 'package:flutter_test/flutter_test.dart';
import 'package:permission_kit/permission_kit.dart';

void main() {
  test('PermissionManager instance', () {
    final manager = PermissionManager();
    expect(manager, isNotNull);
  });

  test('PermissionStatusInfo creation', () {
    final info = PermissionStatusInfo(
      permission: Permission.camera,
      status: PermissionStatus.granted,
      name: '相机',
      description: '用于拍照',
    );

    expect(info.name, '相机');
    expect(info.isGranted, true);
    expect(info.isDenied, false);
    expect(info.isPermanentlyDenied, false);
  });

  test('PermissionStatusInfo status checks', () {
    final granted = PermissionStatusInfo(
      permission: Permission.camera,
      status: PermissionStatus.granted,
      name: '相机',
    );
    expect(granted.isGranted, true);

    final denied = PermissionStatusInfo(
      permission: Permission.camera,
      status: PermissionStatus.denied,
      name: '相机',
    );
    expect(denied.isDenied, true);
    expect(denied.needsRequest, true);

    final permanentlyDenied = PermissionStatusInfo(
      permission: Permission.camera,
      status: PermissionStatus.permanentlyDenied,
      name: '相机',
    );
    expect(permanentlyDenied.isPermanentlyDenied, true);
  });

  test('PermissionRequestResult calculation', () {
    final permissions = [
      PermissionStatusInfo(
        permission: Permission.camera,
        status: PermissionStatus.granted,
        name: '相机',
      ),
      PermissionStatusInfo(
        permission: Permission.microphone,
        status: PermissionStatus.denied,
        name: '麦克风',
      ),
      PermissionStatusInfo(
        permission: Permission.photos,
        status: PermissionStatus.permanentlyDenied,
        name: '相册',
      ),
    ];

    final result = PermissionRequestResult(permissions: permissions);

    expect(result.allGranted, false);
    expect(result.granted.length, 1);
    expect(result.denied.length, 1);
    expect(result.permanentlyDenied.length, 1);
    expect(result.hasDenied, true);
    expect(result.hasPermanentlyDenied, true);
    expect(result.grantedRate, closeTo(0.33, 0.01));
  });

  test('PermissionRequestResult all granted', () {
    final permissions = [
      PermissionStatusInfo(
        permission: Permission.camera,
        status: PermissionStatus.granted,
        name: '相机',
      ),
      PermissionStatusInfo(
        permission: Permission.microphone,
        status: PermissionStatus.granted,
        name: '麦克风',
      ),
    ];

    final result = PermissionRequestResult(permissions: permissions);

    expect(result.allGranted, true);
    expect(result.granted.length, 2);
    expect(result.denied.length, 0);
    expect(result.grantedRate, 1.0);
  });

  test('PermissionStatusInfo serialization', () {
    final info = PermissionStatusInfo(
      permission: Permission.camera,
      status: PermissionStatus.granted,
      name: '相机',
      description: '用于拍照',
    );

    final json = info.toJson();
    expect(json['name'], '相机');
    expect(json['description'], '用于拍照');
  });

  test('PermissionRequestResult serialization', () {
    final permissions = [
      PermissionStatusInfo(
        permission: Permission.camera,
        status: PermissionStatus.granted,
        name: '相机',
      ),
    ];

    final result = PermissionRequestResult(permissions: permissions);
    final json = result.toJson();

    expect(json['allGranted'], true);
    expect(json['grantedCount'], 1);
    expect(json['deniedCount'], 0);
  });
}
