# Getting Started with Permission Kit

本指南将帮助你快速开始使用 Permission Kit。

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

## 平台配置

### Android 配置

在 `android/app/src/main/AndroidManifest.xml` 中添加所需权限：

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <!-- 相机 -->
    <uses-permission android:name="android.permission.CAMERA" />
    
    <!-- 存储 -->
    <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
    <uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
    
    <!-- 麦克风 -->
    <uses-permission android:name="android.permission.RECORD_AUDIO" />
    
    <!-- 位置 -->
    <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
    <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
    
    <!-- 联系人 -->
    <uses-permission android:name="android.permission.READ_CONTACTS" />
    <uses-permission android:name="android.permission.WRITE_CONTACTS" />
    
    <!-- 日历 -->
    <uses-permission android:name="android.permission.READ_CALENDAR" />
    <uses-permission android:name="android.permission.WRITE_CALENDAR" />
    
    <!-- 蓝牙 -->
    <uses-permission android:name="android.permission.BLUETOOTH" />
    <uses-permission android:name="android.permission.BLUETOOTH_ADMIN" />
    <uses-permission android:name="android.permission.BLUETOOTH_SCAN" />
    <uses-permission android:name="android.permission.BLUETOOTH_CONNECT" />
    
    <application>
        <!-- ... -->
    </application>
</manifest>
```

### iOS 配置

在 `ios/Runner/Info.plist` 中添加权限描述：

```xml
<dict>
    <!-- 相机 -->
    <key>NSCameraUsageDescription</key>
    <string>需要访问相机以拍摄照片和录制视频</string>
    
    <!-- 相册 -->
    <key>NSPhotoLibraryUsageDescription</key>
    <string>需要访问相册以选择照片和视频</string>
    <key>NSPhotoLibraryAddUsageDescription</key>
    <string>需要访问相册以保存照片和视频</string>
    
    <!-- 麦克风 -->
    <key>NSMicrophoneUsageDescription</key>
    <string>需要访问麦克风以录制音频</string>
    
    <!-- 位置 -->
    <key>NSLocationWhenInUseUsageDescription</key>
    <string>需要访问位置以提供定位服务</string>
    <key>NSLocationAlwaysUsageDescription</key>
    <string>需要始终访问位置以提供后台定位服务</string>
    <key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
    <string>需要访问位置以提供定位服务</string>
    
    <!-- 联系人 -->
    <key>NSContactsUsageDescription</key>
    <string>需要访问联系人以选择联系人</string>
    
    <!-- 日历 -->
    <key>NSCalendarsUsageDescription</key>
    <string>需要访问日历以查看和创建事件</string>
    
    <!-- 提醒事项 -->
    <key>NSRemindersUsageDescription</key>
    <string>需要访问提醒事项以创建提醒</string>
    
    <!-- 蓝牙 -->
    <key>NSBluetoothAlwaysUsageDescription</key>
    <string>需要访问蓝牙以连接设备</string>
    <key>NSBluetoothPeripheralUsageDescription</key>
    <string>需要访问蓝牙以连接外围设备</string>
</dict>
```

## 基础使用

### 1. 导入包

```dart
import 'package:permission_kit/permission_kit.dart';
```

### 2. 创建管理器实例

```dart
final manager = PermissionManager();
```

## 请求权限

### 请求单个权限

```dart
// 使用快捷方法
final result = await manager.requestCamera();

if (result.isGranted) {
  print('相机权限已授权');
  // 可以使用相机
} else if (result.isDenied) {
  print('相机权限被拒绝');
} else if (result.isPermanentlyDenied) {
  print('相机权限被永久拒绝');
  // 需要引导用户去设置
}
```

### 使用通用方法请求权限

```dart
final result = await manager.requestPermission(
  Permission.camera,
  name: '相机',
  description: '用于拍照和录像',
);

print('权限名称: ${result.name}');
print('权限状态: ${result.status}');
print('是否授权: ${result.isGranted}');
```

### 请求多个权限

```dart
final result = await manager.requestPermissions([
  Permission.camera,
  Permission.microphone,
  Permission.photos,
]);

print('全部授权: ${result.allGranted}');
print('授权数量: ${result.granted.length}');
print('拒绝数量: ${result.denied.length}');
print('永久拒绝数量: ${result.permanentlyDenied.length}');
print('授权率: ${(result.grantedRate * 100).toStringAsFixed(1)}%');

// 遍历结果
for (final permission in result.permissions) {
  print('${permission.name}: ${permission.status}');
}
```

## 检查权限状态

### 检查单个权限

```dart
final status = await manager.checkPermission(Permission.camera);

if (status.isGranted) {
  print('相机权限已授权');
} else if (status.needsRequest) {
  print('需要请求相机权限');
}
```

### 检查多个权限

```dart
final statuses = await manager.checkPermissions([
  Permission.camera,
  Permission.microphone,
  Permission.photos,
]);

for (final status in statuses) {
  print('${status.name}: ${status.isGranted ? "✅" : "❌"}');
}
```

## 使用对话框

### 权限说明对话框

在请求权限前显示说明：

```dart
final shouldRequest = await PermissionDialog.showRationaleDialog(
  context,
  title: '需要相机权限',
  message: '应用需要访问相机以拍摄照片和录制视频，这将帮助您记录精彩瞬间。',
  confirmText: '授权',
  cancelText: '取消',
);

if (shouldRequest == true) {
  final result = await manager.requestCamera();
  // 处理结果
}
```

### 永久拒绝对话框

当权限被永久拒绝时：

```dart
final status = await manager.checkPermission(Permission.camera);

if (status.isPermanentlyDenied) {
  final shouldOpen = await PermissionDialog.showPermanentlyDeniedDialog(
    context,
    title: '权限被永久拒绝',
    message: '相机权限已被永久拒绝，请在设置中手动开启权限。',
    settingsText: '打开设置',
    cancelText: '取消',
  );

  if (shouldOpen == true) {
    await manager.openAppSettings();
  }
}
```

### 多权限请求对话框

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
  
  // 显示结果
  await PermissionDialog.showResultDialog(context, result: result);
}
```

### 结果对话框

显示权限请求结果：

```dart
final result = await manager.requestPermissions([...]);

await PermissionDialog.showResultDialog(
  context,
  result: result,
  title: '权限请求结果',
  okText: '确定',
);
```

## 完整工作流程

### 场景 1: 拍照功能

```dart
Future<void> takePhoto(BuildContext context) async {
  final manager = PermissionManager();
  
  // 1. 检查权限状态
  final status = await manager.checkPermission(Permission.camera);
  
  // 2. 如果已授权，直接使用
  if (status.isGranted) {
    await _openCamera();
    return;
  }
  
  // 3. 如果永久拒绝，引导去设置
  if (status.isPermanentlyDenied) {
    final shouldOpen = await PermissionDialog.showPermanentlyDeniedDialog(
      context,
      title: '权限被永久拒绝',
      message: '相机权限已被永久拒绝，请在设置中手动开启。',
    );
    
    if (shouldOpen == true) {
      await manager.openAppSettings();
    }
    return;
  }
  
  // 4. 显示权限说明
  final shouldRequest = await PermissionDialog.showRationaleDialog(
    context,
    title: '需要相机权限',
    message: '应用需要访问相机以拍摄照片。',
  );
  
  if (shouldRequest != true) return;
  
  // 5. 请求权限
  final result = await manager.requestCamera();
  
  // 6. 处理结果
  if (result.isGranted) {
    await _openCamera();
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('相机权限被拒绝')),
    );
  }
}

Future<void> _openCamera() async {
  // 打开相机的代码
}
```

### 场景 2: 批量权限请求

```dart
Future<void> setupApp(BuildContext context) async {
  final manager = PermissionManager();
  
  // 显示多权限对话框
  final shouldRequest = await PermissionDialog.showMultiplePermissionsDialog(
    context,
    title: '应用初始化',
    permissions: ['相机', '麦克风', '位置', '通知'],
    message: '为了提供完整功能，应用需要以下权限：',
  );
  
  if (shouldRequest != true) return;
  
  // 请求所有权限
  final result = await manager.requestPermissions([
    Permission.camera,
    Permission.microphone,
    Permission.location,
    Permission.notification,
  ]);
  
  // 显示结果
  await PermissionDialog.showResultDialog(context, result: result);
  
  // 根据结果决定下一步
  if (result.allGranted) {
    // 所有权限已授权，继续初始化
    await _initializeApp();
  } else if (result.hasPermanentlyDenied) {
    // 有权限被永久拒绝
    final shouldOpen = await PermissionDialog.showPermanentlyDeniedDialog(
      context,
      title: '部分权限被拒绝',
      message: '部分功能可能无法使用，请在设置中开启权限。',
    );
    
    if (shouldOpen == true) {
      await manager.openAppSettings();
    }
  }
}

Future<void> _initializeApp() async {
  // 应用初始化代码
}
```

## 常用权限快捷方法

```dart
final manager = PermissionManager();

// 相机
await manager.requestCamera();

// 相册
await manager.requestPhotos();

// 麦克风
await manager.requestMicrophone();

// 位置
await manager.requestLocation();

// 始终位置
await manager.requestLocationAlways();

// 通知
await manager.requestNotification();

// 联系人
await manager.requestContacts();

// 日历
await manager.requestCalendar();

// 存储
await manager.requestStorage();

// 蓝牙
await manager.requestBluetooth();
```

## 高级用法

### 检查是否应该显示说明

```dart
final shouldShow = await manager.shouldShowRationale(Permission.camera);

if (shouldShow) {
  // 显示权限说明
  await PermissionDialog.showRationaleDialog(context, ...);
}
```

### 检查服务是否启用

```dart
final isEnabled = await manager.isServiceEnabled(Permission.location);

if (!isEnabled) {
  // 位置服务未启用
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text('位置服务未启用'),
      content: Text('请在设置中开启位置服务'),
    ),
  );
}
```

### 自定义权限名称和描述

```dart
final result = await manager.requestPermissions(
  [Permission.camera, Permission.microphone],
  names: {
    Permission.camera: '摄像头',
    Permission.microphone: '录音',
  },
  descriptions: {
    Permission.camera: '用于视频通话',
    Permission.microphone: '用于语音通话',
  },
);
```

## 错误处理

```dart
try {
  final result = await manager.requestCamera();
  // 处理结果
} catch (e) {
  print('请求权限失败: $e');
  // 显示错误提示
}
```

## 最佳实践

1. **在使用前检查**: 总是在使用功能前检查权限状态
2. **提供说明**: 在请求权限前向用户解释为什么需要这个权限
3. **处理拒绝**: 优雅地处理权限被拒绝的情况
4. **引导设置**: 对于永久拒绝的权限，引导用户去设置页面
5. **批量请求**: 相关的权限可以一次性请求
6. **缓存状态**: 可以缓存权限状态以减少检查次数

## 下一步

- 查看 [README.md](README.md) 了解更多功能
- 运行 [example](example/) 查看完整示例
- 查看 [CHANGELOG.md](CHANGELOG.md) 了解版本历史

## 支持

如有问题或建议，请访问：
- GitHub Issues: https://github.com/h1s97x/PermissionKit/issues
- 文档: https://github.com/h1s97x/PermissionKit
