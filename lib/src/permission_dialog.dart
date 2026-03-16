import 'package:flutter/material.dart';
import 'models/models.dart';

/// 权限对话框辅助类
///
/// 提供预设的权限对话框样式，简化权限请求流程。
///
/// ## 使用示例
///
/// ```dart
/// // 显示权限说明对话框
/// final shouldRequest = await PermissionDialog.showRationaleDialog(
///   context,
///   title: '需要相机权限',
///   message: '应用需要访问相机以拍摄照片',
/// );
///
/// if (shouldRequest == true) {
///   await manager.requestCamera();
/// }
///
/// // 显示永久拒绝对话框
/// final shouldOpen = await PermissionDialog.showPermanentlyDeniedDialog(
///   context,
///   title: '权限被永久拒绝',
///   message: '请在设置中手动开启权限',
/// );
///
/// if (shouldOpen == true) {
///   await manager.openAppSettings();
/// }
/// ```
class PermissionDialog {
  /// 显示权限说明对话框
  ///
  /// 在请求权限前显示，向用户解释为什么需要该权限。
  ///
  /// 返回 `true` 表示用户同意，`false` 表示用户拒绝，`null` 表示对话框被关闭。
  static Future<bool?> showRationaleDialog(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = '授权',
    String cancelText = '取消',
  }) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(cancelText),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(confirmText),
          ),
        ],
      ),
    );
  }

  /// 显示权限被拒绝对话框
  static Future<bool?> showDeniedDialog(
    BuildContext context, {
    required String title,
    required String message,
    String settingsText = '去设置',
    String cancelText = '取消',
  }) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(cancelText),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(settingsText),
          ),
        ],
      ),
    );
  }

  /// 显示权限永久拒绝对话框
  static Future<bool?> showPermanentlyDeniedDialog(
    BuildContext context, {
    required String title,
    required String message,
    String settingsText = '打开设置',
    String cancelText = '取消',
  }) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(message),
            const SizedBox(height: 16),
            const Text(
              '请在设置中手动开启权限',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(cancelText),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(settingsText),
          ),
        ],
      ),
    );
  }

  /// 显示多权限请求对话框
  static Future<bool?> showMultiplePermissionsDialog(
    BuildContext context, {
    required String title,
    required List<String> permissions,
    String message = '应用需要以下权限：',
    String confirmText = '授权',
    String cancelText = '取消',
  }) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(message),
            const SizedBox(height: 16),
            ...permissions.map((permission) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle_outline, size: 20),
                      const SizedBox(width: 8),
                      Expanded(child: Text(permission)),
                    ],
                  ),
                )),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(cancelText),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(confirmText),
          ),
        ],
      ),
    );
  }

  /// 显示权限结果对话框
  static Future<void> showResultDialog(
    BuildContext context, {
    required PermissionRequestResult result,
    String title = '权限请求结果',
    String okText = '确定',
  }) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (result.allGranted)
              const Row(
                children: [
                  Icon(Icons.check_circle, color: Colors.green),
                  SizedBox(width: 8),
                  Text('所有权限已授权'),
                ],
              )
            else ...[
              if (result.granted.isNotEmpty) ...[
                const Text('已授权:',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                ...result.granted.map((p) => Text('  • ${p.name}')),
                const SizedBox(height: 8),
              ],
              if (result.denied.isNotEmpty) ...[
                const Text('已拒绝:',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.orange)),
                ...result.denied.map((p) => Text('  • ${p.name}')),
                const SizedBox(height: 8),
              ],
              if (result.permanentlyDenied.isNotEmpty) ...[
                const Text('永久拒绝:',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.red)),
                ...result.permanentlyDenied.map((p) => Text('  • ${p.name}')),
              ],
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(okText),
          ),
        ],
      ),
    );
  }
}
