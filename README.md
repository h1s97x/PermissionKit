# Permission Kit

一个功能全面的 Flutter 权限管理工具包，提供统一的权限请求、状态检查和设置导航功能。

## 功能特性

- ✅ **统一权限请求**: 简化的 API 用于请求单个或多个权限
- ✅ **权限状态检查**: 实时检查权限状态
- ✅ **权限对话框**: 内置权限说明和引导对话框
- ✅ **设置导航**: 一键跳转到应用设置页面
- ✅ **批量权限管理**: 同时请求和管理多个权限
- ✅ **权限结果分析**: 详细的权限请求结果统计
- ✅ **常用权限快捷方法**: 相机、相册、麦克风等常用权限的快捷方法
- ✅ **跨平台支持**: Android、iOS、Windows、Linux、macOS

## 支持的权限

- 📷 相机 (Camera)
- 🖼️ 相册 (Photos)
- 🎤 麦克风 (Microphone)
- 📍 位置 (Location)
- 🔔 通知 (Notification)
- 👥 联系人 (Contacts)
- 📅 日历 (Calendar)
- 💾 存储 (Storage)
- 📱 蓝牙 (Bluetooth)
- 📞 电话 (Phone)
- 💬 短信 (SMS)
- 以及更多...

## 安装

在 `pubspec.yaml` 中添加依赖：

```yaml
dependencies:
  permission_kit: ^1.0.0
```

运行：

```bash
flutter pub get
```

## 快速开始

### 1. 请求单个权限

```dart
import 'package:permission_kit/permission_kit.dart';

final manager = PermissionManager();

// 请求相机权限
final result = await manager.requestCamera();

if (result.isGranted) {
  print('相机权限已授权');
} else if (result.isPermanentlyDenied) {
  print('相机权限被永久拒绝');
  // 引导用户去设置
  await manager.openAppSettings();
}
```

### 2. 请求多个权限

```dart
final result = await manager.requestPermissions([
  Permission.camera,
  Permission.microphone,
  Permission.photos,
]);

print('授权率: ${result.grantedRate * 100}%');
print('已授权: ${result.granted.length}');
print('已拒绝: ${result.denied.length}');
print('永久拒绝: ${result.permanentlyDenied.length}');

if (result.allGranted) {
  print('所有权限已授权');
}
```

### 3. 检查权限状态

```dart
// 检查单个权限
final cameraStatus = await manager.checkPermission(Permission.camera);
print('相机权限状态: ${cameraStatus.status}');

// 检查多个权限
final statuses = await manager.checkPermissions([
  Permission.camera,
  Permission.microphone,
]);

for (final status in statuses) {
  print('${status.name}: ${status.isGranted ? "已授权" : "未授权"}');
}
```

### 4. 使用权限对话框

```dart
// 显示权限说明对话框
final shouldRequest = await PermissionDialog.showRationaleDialog(
  context,
  title: '需要相机权限',
  message: '应用需要访问相机以拍摄照片',
);

if (shouldRequest == true) {
  await manager.requestCamera();
}

// 显示永久拒绝对话框
final shouldOpenSettings = await PermissionDialog.showPermanentlyDeniedDialog(
  context,
  title: '权限被拒绝',
  message: '相机权限已被永久拒绝，请在设置中手动开启',
);

if (shouldOpenSettings == true) {
  await manager.openAppSettings();
}
```

### 5. 批量权限请求对话框

```dart
final shouldRequest = await PermissionDialog.showMultiplePermissionsDialog(
  context,
  title: '需要多个权限',
  permissions: ['相机', '麦克风', '相册'],
  message: '应用需要以下权限以提供完整功能：',
);

if (shouldRequest == true) {
  final result = await manager.requestPermissions([
    Permission.camera,
    Permission.microphone,
    Permission.photos,
  ]);
  
  // 显示结果对话框
  await PermissionDialog.showResultDialog(context, result: result);
}
```

## 完整示例

```dart
import 'package:flutter/material.dart';
import 'package:permission_kit/permission_kit.dart';

class CameraPage extends StatefulWidget {
  @override
  _CameraPageState createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  final _manager = PermissionManager();
  bool _hasPermission = false;

  @override
  void initState() {
    super.initState();
    _checkPermission();
  }

  Future<void> _checkPermission() async {
    final status = await _manager.checkPermission(Permission.camera);
    setState(() => _hasPermission = status.isGranted);
  }

  Future<void> _requestPermission() async {
    // 检查是否永久拒绝
    final isPermanentlyDenied = await _manager.isPermanentlyDenied(
      Permission.camera,
    );

    if (isPermanentlyDenied) {
      final shouldOpen = await PermissionDialog.showPermanentlyDeniedDialog(
        context,
        title: '权限被永久拒绝',
        message: '相机权限已被永久拒绝，请在设置中手动开启',
      );

      if (shouldOpen == true) {
        await _manager.openAppSettings();
      }
      return;
    }

    // 显示权限说明
    final shouldRequest = await PermissionDialog.showRationaleDialog(
      context,
      title: '需要相机权限',
      message: '应用需要访问相机以拍摄照片和录制视频',
    );

    if (shouldRequest != true) return;

    // 请求权限
    final result = await _manager.requestCamera();

    setState(() => _hasPermission = result.isGranted);

    if (result.isGranted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('相机权限已授权')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('相机')),
      body: Center(
        child: _hasPermission
            ? Text('相机权限已授权，可以使用相机')
            : ElevatedButton(
                onPressed: _requestPermission,
                child: Text('请求相机权限'),
              ),
      ),
    );
  }
}
```

## API 文档

### PermissionManager

主要的权限管理类。

#### 方法

**基础方法:**
- `requestPermission(permission, {name, description})` - 请求单个权限
- `requestPermissions(permissions, {names, descriptions})` - 请求多个权限
- `checkPermission(permission, {name, description})` - 检查单个权限状态
- `checkPermissions(permissions, {names, descriptions})` - 检查多个权限状态
- `openAppSettings()` - 打开应用设置
- `isPermanentlyDenied(permission)` - 检查权限是否被永久拒绝
- `shouldShowRationale(permission)` - 检查是否应该显示权限说明
- `isServiceEnabled(permission)` - 检查服务是否启用

**快捷方法:**
- `requestCamera()` - 请求相机权限
- `requestPhotos()` - 请求相册权限
- `requestMicrophone()` - 请求麦克风权限
- `requestLocation()` - 请求位置权限
- `requestLocationAlways()` - 请求始终位置权限
- `requestNotification()` - 请求通知权限
- `requestContacts()` - 请求联系人权限
- `requestCalendar()` - 请求日历权限
- `requestStorage()` - 请求存储权限
- `requestBluetooth()` - 请求蓝牙权限

### PermissionDialog

权限对话框辅助类。

#### 方法

- `showRationaleDialog(context, {title, message, confirmText, cancelText})` - 显示权限说明对话框
- `showDeniedDialog(context, {title, message, settingsText, cancelText})` - 显示权限被拒绝对话框
- `showPermanentlyDeniedDialog(context, {title, message, settingsText, cancelText})` - 显示权限永久拒绝对话框
- `showMultiplePermissionsDialog(context, {title, permissions, message, confirmText, cancelText})` - 显示多权限请求对话框
- `showResultDialog(context, {result, title, okText})` - 显示权限结果对话框

### PermissionStatusInfo

权限状态信息。

#### 属性

- `permission` - 权限类型
- `status` - 权限状态
- `name` - 权限名称
- `description` - 权限描述
- `timestamp` - 检查时间
- `isGranted` - 是否已授权
- `isDenied` - 是否被拒绝
- `isPermanentlyDenied` - 是否被永久拒绝
- `isRestricted` - 是否受限
- `isLimited` - 是否有限授权
- `needsRequest` - 是否需要请求

### PermissionRequestResult

权限请求结果。

#### 属性

- `permissions` - 请求的权限列表
- `allGranted` - 是否全部授权
- `granted` - 已授权的权限
- `denied` - 被拒绝的权限
- `permanentlyDenied` - 被永久拒绝的权限
- `timestamp` - 请求时间
- `hasDenied` - 是否有被拒绝的权限
- `hasPermanentlyDenied` - 是否有被永久拒绝的权限
- `grantedRate` - 授权率 (0-1)

## 平台配置

### Android

在 `android/app/src/main/AndroidManifest.xml` 中添加所需权限：

```xml
<manifest>
    <uses-permission android:name="android.permission.CAMERA" />
    <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
    <uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
    <uses-permission android:name="android.permission.RECORD_AUDIO" />
    <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
    <!-- 其他权限... -->
</manifest>
```

### iOS

在 `ios/Runner/Info.plist` 中添加权限描述：

```xml
<dict>
    <key>NSCameraUsageDescription</key>
    <string>需要访问相机以拍摄照片</string>
    
    <key>NSPhotoLibraryUsageDescription</key>
    <string>需要访问相册以选择照片</string>
    
    <key>NSMicrophoneUsageDescription</key>
    <string>需要访问麦克风以录音</string>
    
    <key>NSLocationWhenInUseUsageDescription</key>
    <string>需要访问位置以提供定位服务</string>
    
    <!-- 其他权限描述... -->
</dict>
```

## 最佳实践

### 1. 在使用前检查权限

```dart
Future<void> takePhoto() async {
  final status = await manager.checkPermission(Permission.camera);
  
  if (!status.isGranted) {
    final result = await manager.requestCamera();
    if (!result.isGranted) {
      return; // 权限未授权，无法继续
    }
  }
  
  // 使用相机
}
```

### 2. 处理永久拒绝

```dart
if (status.isPermanentlyDenied) {
  final shouldOpen = await PermissionDialog.showPermanentlyDeniedDialog(
    context,
    title: '权限被永久拒绝',
    message: '请在设置中手动开启权限',
  );
  
  if (shouldOpen == true) {
    await manager.openAppSettings();
  }
}
```

### 3. 提供权限说明

```dart
// 在请求权限前显示说明
final shouldRequest = await PermissionDialog.showRationaleDialog(
  context,
  title: '为什么需要这个权限',
  message: '详细说明权限的用途...',
);

if (shouldRequest == true) {
  await manager.requestPermission(permission);
}
```

### 4. 批量请求相关权限

```dart
// 一次性请求相关的多个权限
final result = await manager.requestPermissions([
  Permission.camera,
  Permission.microphone,
  Permission.storage,
]);

if (result.allGranted) {
  // 所有权限已授权，可以使用功能
}
```

## 注意事项

1. **权限描述**: iOS 必须在 Info.plist 中提供权限使用说明
2. **Android 权限**: Android 6.0+ 需要运行时权限请求
3. **永久拒绝**: 用户永久拒绝后只能通过设置页面授权
4. **权限分组**: 某些权限在同一组，授权一个会影响其他
5. **平台差异**: 不同平台支持的权限可能不同

## 许可证

MIT License

## 贡献

欢迎提交 Issue 和 Pull Request！

## 相关链接

- [GitHub](https://github.com/h1s97x/PermissionKit)
- [问题反馈](https://github.com/h1s97x/PermissionKit/issues)
- [permission_handler](https://pub.dev/packages/permission_handler)
