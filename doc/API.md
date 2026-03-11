# permission_kit API 参考

本文档提供 permission_kit 的完整 API 参考。

## 目录

- [PermissionManager](#permissionmanager)
  - [基础方法](#基础方法)
  - [快捷方法](#快捷方法)
  - [辅助方法](#辅助方法)
- [PermissionDialog](#permissiondialog)
- [数据模型](#数据模型)
  - [PermissionStatusInfo](#permissionstatusinfo)
  - [PermissionRequestResult](#permissionrequestresult)
- [完整示例](#完整示例)

---

## PermissionManager

主要的权限管理类，提供统一的权限请求和检查接口。

### 基础方法

#### requestPermission

```dart
Future<PermissionStatusInfo> requestPermission(
  Permission permission, {
  String? name,
  String? description,
})
```

请求单个权限。

**参数:**

- `permission`: 要请求的权限类型
- `name`: 权限的显示名称（可选）
- `description`: 权限的描述信息（可选）

**返回:** `Future<PermissionStatusInfo>` - 权限状态信息

**示例:**

```dart
final manager = PermissionManager();
final result = await manager.requestPermission(
  Permission.camera,
  name: '相机',
  description: '用于拍照和录像',
);

if (result.isGranted) {
  print('权限已授权');
}
```

#### requestPermissions

```dart
Future<PermissionRequestResult> requestPermissions(
  List<Permission> permissions, {
  Map<Permission, String>? names,
  Map<Permission, String>? descriptions,
})
```

请求多个权限。

**参数:**

- `permissions`: 要请求的权限列表
- `names`: 权限名称映射（可选）
- `descriptions`: 权限描述映射（可选）

**返回:** `Future<PermissionRequestResult>` - 权限请求结果

**示例:**

```dart
final manager = PermissionManager();
final result = await manager.requestPermissions([
  Permission.camera,
  Permission.microphone,
  Permission.photos,
]);

print('授权率: ${result.grantedRate * 100}%');
print('全部授权: ${result.allGranted}');
```

#### checkPermission

```dart
Future<PermissionStatusInfo> checkPermission(
  Permission permission, {
  String? name,
  String? description,
})
```

检查单个权限状态。

**返回:** `Future<PermissionStatusInfo>` - 权限状态信息

**示例:**

```dart
final manager = PermissionManager();
final status = await manager.checkPermission(Permission.camera);

if (status.isGranted) {
  print('相机权限已授权');
} else if (status.isPermanentlyDenied) {
  print('相机权限被永久拒绝');
}
```

#### checkPermissions

```dart
Future<List<PermissionStatusInfo>> checkPermissions(
  List<Permission> permissions, {
  Map<Permission, String>? names,
  Map<Permission, String>? descriptions,
})
```

检查多个权限状态。

**返回:** `Future<List<PermissionStatusInfo>>` - 权限状态列表

**示例:**

```dart
final manager = PermissionManager();
final statuses = await manager.checkPermissions([
  Permission.camera,
  Permission.microphone,
]);

for (final status in statuses) {
  print('${status.name}: ${status.isGranted}');
}
```

### 快捷方法

#### requestCamera

```dart
Future<PermissionStatusInfo> requestCamera()
```

请求相机权限。

**示例:**

```dart
final result = await manager.requestCamera();
```

#### requestPhotos

```dart
Future<PermissionStatusInfo> requestPhotos()
```

请求相册权限。

#### requestMicrophone

```dart
Future<PermissionStatusInfo> requestMicrophone()
```

请求麦克风权限。

#### requestLocation

```dart
Future<PermissionStatusInfo> requestLocation()
```

请求位置权限（使用时）。

#### requestLocationAlways

```dart
Future<PermissionStatusInfo> requestLocationAlways()
```

请求始终位置权限。

#### requestNotification

```dart
Future<PermissionStatusInfo> requestNotification()
```

请求通知权限。

#### requestContacts

```dart
Future<PermissionStatusInfo> requestContacts()
```

请求联系人权限。

#### requestCalendar

```dart
Future<PermissionStatusInfo> requestCalendar()
```

请求日历权限。

#### requestStorage

```dart
Future<PermissionStatusInfo> requestStorage()
```

请求存储权限。

#### requestBluetooth

```dart
Future<PermissionStatusInfo> requestBluetooth()
```

请求蓝牙权限。

### 辅助方法

#### openAppSettings

```dart
Future<bool> openAppSettings()
```

打开应用设置页面。

**返回:** `Future<bool>` - 是否成功打开设置

**示例:**

```dart
final opened = await manager.openAppSettings();
if (opened) {
  print('已打开设置页面');
}
```

#### isPermanentlyDenied

```dart
Future<bool> isPermanentlyDenied(Permission permission)
```

检查权限是否被永久拒绝。

**返回:** `Future<bool>` - 是否永久拒绝

**示例:**

```dart
final isPermanent = await manager.isPermanentlyDenied(Permission.camera);
if (isPermanent) {
  // 引导用户去设置
  await manager.openAppSettings();
}
```

#### shouldShowRationale

```dart
Future<bool> shouldShowRationale(Permission permission)
```

检查是否应该显示权限说明。

**返回:** `Future<bool>` - 是否应该显示说明

#### isServiceEnabled

```dart
Future<bool> isServiceEnabled(Permission permission)
```

检查相关服务是否启用（如位置服务）。

**返回:** `Future<bool>` - 服务是否启用

---

## PermissionDialog

权限对话框辅助类，提供预设的对话框样式。

### showRationaleDialog

```dart
static Future<bool?> showRationaleDialog(
  BuildContext context, {
  String? title,
  String? message,
  String? confirmText,
  String? cancelText,
})
```

显示权限说明对话框。

**参数:**

- `title`: 对话框标题
- `message`: 说明信息
- `confirmText`: 确认按钮文本
- `cancelText`: 取消按钮文本

**返回:** `Future<bool?>` - 用户是否确认

**示例:**

```dart
final shouldRequest = await PermissionDialog.showRationaleDialog(
  context,
  title: '需要相机权限',
  message: '应用需要访问相机以拍摄照片',
);

if (shouldRequest == true) {
  await manager.requestCamera();
}
```

### showPermanentlyDeniedDialog

```dart
static Future<bool?> showPermanentlyDeniedDialog(
  BuildContext context, {
  String? title,
  String? message,
  String? settingsText,
  String? cancelText,
})
```

显示权限永久拒绝对话框。

**示例:**

```dart
final shouldOpen = await PermissionDialog.showPermanentlyDeniedDialog(
  context,
  title: '权限被永久拒绝',
  message: '请在设置中手动开启权限',
);

if (shouldOpen == true) {
  await manager.openAppSettings();
}
```

### showMultiplePermissionsDialog

```dart
static Future<bool?> showMultiplePermissionsDialog(
  BuildContext context, {
  String? title,
  required List<String> permissions,
  String? message,
  String? confirmText,
  String? cancelText,
})
```

显示多权限请求对话框。

**示例:**

```dart
final shouldRequest = await PermissionDialog.showMultiplePermissionsDialog(
  context,
  title: '需要多个权限',
  permissions: ['相机', '麦克风', '相册'],
  message: '应用需要以下权限：',
);
```

### showResultDialog

```dart
static Future<void> showResultDialog(
  BuildContext context, {
  required PermissionRequestResult result,
  String? title,
  String? okText,
})
```

显示权限请求结果对话框。

**示例:**

```dart
await PermissionDialog.showResultDialog(
  context,
  result: result,
  title: '权限请求结果',
);
```

---

## 数据模型

### PermissionStatusInfo

权限状态信息。

```dart
class PermissionStatusInfo {
  final Permission permission;      // 权限类型
  final PermissionStatus status;    // 权限状态
  final String name;                // 权限名称
  final String description;         // 权限描述
  final DateTime timestamp;         // 检查时间
  
  // 便捷 getter
  bool get isGranted;               // 是否已授权
  bool get isDenied;                // 是否被拒绝
  bool get isPermanentlyDenied;     // 是否永久拒绝
  bool get isRestricted;            // 是否受限
  bool get isLimited;               // 是否有限授权
  bool get needsRequest;            // 是否需要请求
}
```

**示例:**

```dart
final status = await manager.checkPermission(Permission.camera);

print('权限: ${status.name}');
print('状态: ${status.status}');
print('已授权: ${status.isGranted}');
print('永久拒绝: ${status.isPermanentlyDenied}');
```

### PermissionRequestResult

权限请求结果。

```dart
class PermissionRequestResult {
  final List<PermissionStatusInfo> permissions;  // 所有权限状态
  final DateTime timestamp;                      // 请求时间
  
  // 便捷 getter
  bool get allGranted;                           // 是否全部授权
  List<PermissionStatusInfo> get granted;        // 已授权的权限
  List<PermissionStatusInfo> get denied;         // 被拒绝的权限
  List<PermissionStatusInfo> get permanentlyDenied;  // 永久拒绝的权限
  bool get hasDenied;                            // 是否有被拒绝的
  bool get hasPermanentlyDenied;                 // 是否有永久拒绝的
  double get grantedRate;                        // 授权率 (0-1)
}
```

**示例:**

```dart
final result = await manager.requestPermissions([...]);

print('全部授权: ${result.allGranted}');
print('授权数: ${result.granted.length}');
print('拒绝数: ${result.denied.length}');
print('授权率: ${(result.grantedRate * 100).toStringAsFixed(1)}%');

// 遍历结果
for (final permission in result.permissions) {
  print('${permission.name}: ${permission.status}');
}
```

---

## 完整示例

```dart
import 'package:flutter/material.dart';
import 'package:permission_kit/permission_kit.dart';

class PermissionExample extends StatefulWidget {
  @override
  State<PermissionExample> createState() => _PermissionExampleState();
}

class _PermissionExampleState extends State<PermissionExample> {
  final _manager = PermissionManager();
  Map<Permission, PermissionStatusInfo> _statuses = {};

  @override
  void initState() {
    super.initState();
    _checkPermissions();
  }

  Future<void> _checkPermissions() async {
    final permissions = [
      Permission.camera,
      Permission.microphone,
      Permission.photos,
      Permission.location,
    ];

    final statuses = await _manager.checkPermissions(permissions);
    
    setState(() {
      _statuses = {
        for (var status in statuses) status.permission: status
      };
    });
  }

  Future<void> _requestPermission(Permission permission) async {
    final status = _statuses[permission];
    
    if (status?.isPermanentlyDenied == true) {
      final shouldOpen = await PermissionDialog.showPermanentlyDeniedDialog(
        context,
        title: '权限被永久拒绝',
        message: '请在设置中手动开启权限',
      );
      
      if (shouldOpen == true) {
        await _manager.openAppSettings();
      }
      return;
    }

    final result = await _manager.requestPermission(permission);
    
    setState(() {
      _statuses[permission] = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('权限管理')),
      body: ListView(
        children: [
          _buildPermissionTile(Permission.camera, '相机'),
          _buildPermissionTile(Permission.microphone, '麦克风'),
          _buildPermissionTile(Permission.photos, '相册'),
          _buildPermissionTile(Permission.location, '位置'),
        ],
      ),
    );
  }

  Widget _buildPermissionTile(Permission permission, String name) {
    final status = _statuses[permission];
    final isGranted = status?.isGranted ?? false;

    return ListTile(
      leading: Icon(
        isGranted ? Icons.check_circle : Icons.cancel,
        color: isGranted ? Colors.green : Colors.red,
      ),
      title: Text(name),
      subtitle: Text(status?.status.toString() ?? '未知'),
      trailing: ElevatedButton(
        onPressed: isGranted ? null : () => _requestPermission(permission),
        child: Text(isGranted ? '已授权' : '请求'),
      ),
    );
  }
}
```

---

**文档版本**: 1.0  
**更新日期**: 2026-03-11  
**项目**: permission_kit
