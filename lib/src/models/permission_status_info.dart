import 'package:permission_handler/permission_handler.dart' as ph;

/// 权限状态信息
class PermissionStatusInfo {
  /// 创建权限状态信息
  PermissionStatusInfo({
    required this.permission,
    required this.status,
    required this.name,
    this.description,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  /// 权限类型
  final ph.Permission permission;

  /// 权限状态
  final ph.PermissionStatus status;

  /// 权限名称
  final String name;

  /// 权限描述
  final String? description;

  /// 检查时间
  final DateTime timestamp;

  /// 是否已授权
  bool get isGranted => status.isGranted;

  /// 是否被拒绝
  bool get isDenied => status.isDenied;

  /// 是否被永久拒绝
  bool get isPermanentlyDenied => status.isPermanentlyDenied;

  /// 是否受限
  bool get isRestricted => status.isRestricted;

  /// 是否有限授权（iOS 14+）
  bool get isLimited => status.isLimited;

  /// 是否需要请求
  bool get needsRequest => isDenied || isRestricted;

  /// 转换为 JSON
  Map<String, dynamic> toJson() {
    return {
      'permission': permission.toString(),
      'status': status.toString(),
      'name': name,
      'description': description,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'PermissionStatusInfo(name: $name, status: $status)';
  }
}
