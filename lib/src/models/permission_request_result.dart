import 'permission_status_info.dart';

/// 权限请求结果
class PermissionRequestResult {
  PermissionRequestResult({
    required this.permissions,
    DateTime? timestamp,
  })  : allGranted = permissions.every((p) => p.isGranted),
        granted = permissions.where((p) => p.isGranted).toList(),
        denied = permissions.where((p) => p.isDenied).toList(),
        permanentlyDenied =
            permissions.where((p) => p.isPermanentlyDenied).toList(),
        timestamp = timestamp ?? DateTime.now();

  /// 请求的权限列表
  final List<PermissionStatusInfo> permissions;

  /// 是否全部授权
  final bool allGranted;

  /// 已授权的权限
  final List<PermissionStatusInfo> granted;

  /// 被拒绝的权限
  final List<PermissionStatusInfo> denied;

  /// 被永久拒绝的权限
  final List<PermissionStatusInfo> permanentlyDenied;

  /// 请求时间
  final DateTime timestamp;

  /// 是否有被拒绝的权限
  bool get hasDenied => denied.isNotEmpty;

  /// 是否有被永久拒绝的权限
  bool get hasPermanentlyDenied => permanentlyDenied.isNotEmpty;

  /// 授权率
  double get grantedRate {
    if (permissions.isEmpty) return 0;
    return granted.length / permissions.length;
  }

  /// 转换为 JSON
  Map<String, dynamic> toJson() {
    return {
      'permissions': permissions.map((p) => p.toJson()).toList(),
      'allGranted': allGranted,
      'grantedCount': granted.length,
      'deniedCount': denied.length,
      'permanentlyDeniedCount': permanentlyDenied.length,
      'grantedRate': grantedRate,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'PermissionRequestResult(allGranted: $allGranted, granted: ${granted.length}/${permissions.length})';
  }
}
