import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart' as ph;
import 'models/models.dart';

/// 权限管理器
///
/// 提供统一的权限请求、检查和管理接口。
///
/// 使用单例模式，确保全局只有一个实例。
///
/// ## 基本使用
///
/// ```dart
/// final manager = PermissionManager();
///
/// // 请求单个权限
/// final result = await manager.requestCamera();
/// if (result.isGranted) {
///   print('相机权限已授权');
/// }
///
/// // 请求多个权限
/// final results = await manager.requestPermissions([
///   Permission.camera,
///   Permission.microphone,
/// ]);
/// print('授权率: ${results.grantedRate}');
/// ```
///
/// ## 权限检查
///
/// ```dart
/// // 检查单个权限
/// final status = await manager.checkPermission(Permission.camera);
/// if (status.isGranted) {
///   print('相机权限已授权');
/// } else if (status.isPermanentlyDenied) {
///   // 引导用户去设置
///   await manager.openAppSettings();
/// }
/// ```
///
/// ## 快捷方法
///
/// 提供了常用权限的快捷方法：
/// - [requestCamera] - 相机权限
/// - [requestPhotos] - 相册权限
/// - [requestMicrophone] - 麦克风权限
/// - [requestLocation] - 位置权限
/// - [requestNotification] - 通知权限
/// - 以及更多...
class PermissionManager {
  factory PermissionManager() => _instance;

  PermissionManager._internal();

  static final PermissionManager _instance = PermissionManager._internal();

  /// 请求单个权限
  Future<PermissionStatusInfo> requestPermission(
    ph.Permission permission, {
    String? name,
    String? description,
  }) async {
    try {
      final status = await permission.request();

      return PermissionStatusInfo(
        permission: permission,
        status: status,
        name: name ?? _getPermissionName(permission),
        description: description,
      );
    } catch (e) {
      debugPrint('Failed to request permission: $e');
      rethrow;
    }
  }

  /// 请求多个权限
  Future<PermissionRequestResult> requestPermissions(
    List<ph.Permission> permissions, {
    Map<ph.Permission, String>? names,
    Map<ph.Permission, String>? descriptions,
  }) async {
    try {
      final statuses = await permissions.request();

      final infos = statuses.entries.map((entry) {
        return PermissionStatusInfo(
          permission: entry.key,
          status: entry.value,
          name: names?[entry.key] ?? _getPermissionName(entry.key),
          description: descriptions?[entry.key],
        );
      }).toList();

      return PermissionRequestResult(permissions: infos);
    } catch (e) {
      debugPrint('Failed to request permissions: $e');
      rethrow;
    }
  }

  /// 检查单个权限状态
  Future<PermissionStatusInfo> checkPermission(
    ph.Permission permission, {
    String? name,
    String? description,
  }) async {
    try {
      final status = await permission.status;

      return PermissionStatusInfo(
        permission: permission,
        status: status,
        name: name ?? _getPermissionName(permission),
        description: description,
      );
    } catch (e) {
      debugPrint('Failed to check permission: $e');
      rethrow;
    }
  }

  /// 检查多个权限状态
  Future<List<PermissionStatusInfo>> checkPermissions(
    List<ph.Permission> permissions, {
    Map<ph.Permission, String>? names,
    Map<ph.Permission, String>? descriptions,
  }) async {
    try {
      final results = await Future.wait(
        permissions.map((permission) async {
          final status = await permission.status;
          return PermissionStatusInfo(
            permission: permission,
            status: status,
            name: names?[permission] ?? _getPermissionName(permission),
            description: descriptions?[permission],
          );
        }),
      );

      return results;
    } catch (e) {
      debugPrint('Failed to check permissions: $e');
      rethrow;
    }
  }

  /// 打开应用设置
  Future<bool> openAppSettings() async {
    try {
      return await ph.openAppSettings();
    } catch (e) {
      debugPrint('Failed to open app settings: $e');
      return false;
    }
  }

  /// 检查权限是否被永久拒绝
  Future<bool> isPermanentlyDenied(ph.Permission permission) async {
    try {
      final status = await permission.status;
      return status.isPermanentlyDenied;
    } catch (e) {
      debugPrint('Failed to check permanently denied: $e');
      return false;
    }
  }

  /// 检查是否应该显示权限说明
  Future<bool> shouldShowRationale(ph.Permission permission) async {
    try {
      return await permission.shouldShowRequestRationale;
    } catch (e) {
      debugPrint('Failed to check should show rationale: $e');
      return false;
    }
  }

  /// 检查服务状态（如位置服务）
  Future<bool> isServiceEnabled(ph.Permission permission) async {
    try {
      // 检查位置服务是否启用
      if (permission == ph.Permission.location ||
          permission == ph.Permission.locationAlways ||
          permission == ph.Permission.locationWhenInUse) {
        final status = await permission.status;
        return !status.isRestricted;
      }
      return true;
    } catch (e) {
      debugPrint('Failed to check service status: $e');
      return false;
    }
  }

  // 常用权限快捷方法

  /// 请求相机权限
  Future<PermissionStatusInfo> requestCamera() {
    return requestPermission(
      ph.Permission.camera,
      name: '相机',
      description: '用于拍照和录像',
    );
  }

  /// 请求相册权限
  Future<PermissionStatusInfo> requestPhotos() {
    return requestPermission(
      ph.Permission.photos,
      name: '相册',
      description: '用于访问照片和视频',
    );
  }

  /// 请求麦克风权限
  Future<PermissionStatusInfo> requestMicrophone() {
    return requestPermission(
      ph.Permission.microphone,
      name: '麦克风',
      description: '用于录音',
    );
  }

  /// 请求位置权限
  Future<PermissionStatusInfo> requestLocation() {
    return requestPermission(
      ph.Permission.location,
      name: '位置',
      description: '用于获取当前位置',
    );
  }

  /// 请求始终位置权限
  Future<PermissionStatusInfo> requestLocationAlways() {
    return requestPermission(
      ph.Permission.locationAlways,
      name: '始终位置',
      description: '用于在后台获取位置',
    );
  }

  /// 请求通知权限
  Future<PermissionStatusInfo> requestNotification() {
    return requestPermission(
      ph.Permission.notification,
      name: '通知',
      description: '用于发送通知',
    );
  }

  /// 请求联系人权限
  Future<PermissionStatusInfo> requestContacts() {
    return requestPermission(
      ph.Permission.contacts,
      name: '联系人',
      description: '用于访问联系人',
    );
  }

  /// 请求日历权限
  Future<PermissionStatusInfo> requestCalendar() {
    return requestPermission(
      ph.Permission.calendarFullAccess,
      name: '日历',
      description: '用于访问日历事件',
    );
  }

  /// 请求存储权限
  Future<PermissionStatusInfo> requestStorage() {
    return requestPermission(
      ph.Permission.storage,
      name: '存储',
      description: '用于读写文件',
    );
  }

  /// 请求蓝牙权限
  Future<PermissionStatusInfo> requestBluetooth() {
    return requestPermission(
      ph.Permission.bluetooth,
      name: '蓝牙',
      description: '用于连接蓝牙设备',
    );
  }

  // 辅助方法

  String _getPermissionName(ph.Permission permission) {
    final permissionMap = {
      ph.Permission.camera: '相机',
      ph.Permission.photos: '相册',
      ph.Permission.microphone: '麦克风',
      ph.Permission.location: '位置',
      ph.Permission.locationAlways: '始终位置',
      ph.Permission.locationWhenInUse: '使用时位置',
      ph.Permission.notification: '通知',
      ph.Permission.contacts: '联系人',
      ph.Permission.calendarFullAccess: '日历',
      ph.Permission.storage: '存储',
      ph.Permission.bluetooth: '蓝牙',
      ph.Permission.bluetoothScan: '蓝牙扫描',
      ph.Permission.bluetoothConnect: '蓝牙连接',
      ph.Permission.bluetoothAdvertise: '蓝牙广播',
      ph.Permission.phone: '电话',
      ph.Permission.sms: '短信',
      ph.Permission.sensors: '传感器',
      ph.Permission.speech: '语音识别',
      ph.Permission.mediaLibrary: '媒体库',
      ph.Permission.activityRecognition: '活动识别',
      ph.Permission.ignoreBatteryOptimizations: '忽略电池优化',
      ph.Permission.accessMediaLocation: '媒体位置',
      ph.Permission.accessNotificationPolicy: '通知策略',
      ph.Permission.manageExternalStorage: '管理外部存储',
      ph.Permission.systemAlertWindow: '悬浮窗',
      ph.Permission.requestInstallPackages: '安装应用',
      ph.Permission.appTrackingTransparency: '应用跟踪',
      ph.Permission.criticalAlerts: '重要提醒',
      ph.Permission.reminders: '提醒事项',
    };

    return permissionMap[permission] ?? permission.toString();
  }
}
