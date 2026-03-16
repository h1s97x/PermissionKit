/// Permission Kit - 功能全面的 Flutter 权限管理工具包
///
/// 提供统一的权限请求、状态检查和设置导航功能。
///
/// ## 快速开始
///
/// ```dart
/// import 'package:permission_kit/permission_kit.dart';
///
/// final manager = PermissionManager();
/// final result = await manager.requestCamera();
///
/// if (result.isGranted) {
///   print('相机权限已授权');
/// }
/// ```
///
/// ## 主要类
///
/// - [PermissionManager]: 权限管理的主类
/// - [PermissionDialog]: 权限对话框辅助类
/// - [PermissionStatusInfo]: 单个权限的状态信息
/// - [PermissionRequestResult]: 批量权限请求的结果
///
/// ## 支持的权限
///
/// - 相机 (Camera)
/// - 相册 (Photos)
/// - 麦克风 (Microphone)
/// - 位置 (Location)
/// - 通知 (Notification)
/// - 联系人 (Contacts)
/// - 日历 (Calendar)
/// - 存储 (Storage)
/// - 蓝牙 (Bluetooth)
/// - 以及更多...
///
/// ## 平台支持
///
/// - Android (API 21+)
/// - iOS (iOS 10+)
/// - Windows
/// - Linux
/// - macOS
///
/// 更多信息请查看 [README](https://github.com/h1s97x/PermissionKit)
library permission_kit;

export 'src/permission_manager.dart';
export 'src/permission_dialog.dart';
export 'src/models/models.dart';

// Re-export permission_handler for convenience
export 'package:permission_handler/permission_handler.dart'
    show Permission, PermissionStatus, ServiceStatus;
