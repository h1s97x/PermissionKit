# permission_kit 快速参考

本文档提供 permission_kit 的快速参考指南。

## 快速开始

### 安装

```yaml
dependencies:
  permission_kit: ^1.0.0
```

```bash
flutter pub get
```

### 基本使用

```dart
import 'package:permission_kit/permission_kit.dart';

// 创建管理器实例
final manager = PermissionManager();

// 请求权限
final result = await manager.requestCamera();

// 检查权限
final status = await manager.checkPermission(Permission.camera);
```

---

## API 速查

### 主要方法

| 方法 | 返回类型 | 说明 |
|------|---------|------|
| `requestPermission()` | `Future<PermissionStatusInfo>` | 请求单个权限 |
| `requestPermissions()` | `Future<PermissionRequestResult>` | 请求多个权限 |
| `checkPermission()` | `Future<PermissionStatusInfo>` | 检查单个权限状态 |
| `checkPermissions()` | `Future<List<PermissionStatusInfo>>` | 检查多个权限状态 |
| `openAppSettings()` | `Future<bool>` | 打开应用设置 |
| `isPermanentlyDenied()` | `Future<bool>` | 检查是否永久拒绝 |

### 快捷方法

| 方法 | 权限类型 |
|------|---------|
| `requestCamera()` | 相机 |
| `requestPhotos()` | 相册 |
| `requestMicrophone()` | 麦克风 |
| `requestLocation()` | 位置 |
| `requestLocationAlways()` | 始终位置 |
| `requestNotification()` | 通知 |
| `requestContacts()` | 联系人 |
| `requestCalendar()` | 日历 |
| `requestStorage()` | 存储 |
| `requestBluetooth()` | 蓝牙 |

### 对话框方法

| 方法 | 说明 |
|------|------|
| `showRationaleDialog()` | 显示权限说明对话框 |
| `showPermanentlyDeniedDialog()` | 显示永久拒绝对话框 |
| `showMultiplePermissionsDialog()` | 显示多权限请求对话框 |
| `showResultDialog()` | 显示结果对话框 |

---

## 数据模型速查

### PermissionStatusInfo

```dart
class PermissionStatusInfo {
  final Permission permission;      // 权限类型
  final PermissionStatus status;    // 权限状态
  final String name;                // 权限名称
  final String description;         // 权限描述
  
  bool get isGranted;               // 是否已授权
  bool get isDenied;                // 是否被拒绝
  bool get isPermanentlyDenied;     // 是否永久拒绝
  bool get needsRequest;            // 是否需要请求
}
```

### PermissionRequestResult

```dart
class PermissionRequestResult {
  final List<PermissionStatusInfo> permissions;  // 所有权限状态
  
  bool get allGranted;                           // 是否全部授权
  List<PermissionStatusInfo> get granted;        // 已授权的权限
  List<PermissionStatusInfo> get denied;         // 被拒绝的权限
  List<PermissionStatusInfo> get permanentlyDenied;  // 永久拒绝的权限
  double get grantedRate;                        // 授权率 (0-1)
}
```

---

## 常用代码片段

### 请求单个权限

```dart
final manager = PermissionManager();
final result = await manager.requestCamera();

if (result.isGranted) {
  print('相机权限已授权');
} else if (result.isPermanentlyDenied) {
  print('相机权限被永久拒绝');
}
```

### 请求多个权限

```dart
final manager = PermissionManager();
final result = await manager.requestPermissions([
  Permission.camera,
  Permission.microphone,
  Permission.photos,
]);

print('授权率: ${(result.grantedRate * 100).toStringAsFixed(1)}%');
print('全部授权: ${result.allGranted}');
```

### 检查权限状态

```dart
final manager = PermissionManager();
final status = await manager.checkPermission(Permission.camera);

if (status.isGranted) {
  print('相机权限已授权');
} else if (status.needsRequest) {
  print('需要请求相机权限');
}
```

### 使用权限说明对话框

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

### 处理永久拒绝

```dart
final status = await manager.checkPermission(Permission.camera);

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

### 批量权限请求

```dart
final shouldRequest = await PermissionDialog.showMultiplePermissionsDialog(
  context,
  title: '需要多个权限',
  permissions: ['相机', '麦克风', '相册'],
);

if (shouldRequest == true) {
  final result = await manager.requestPermissions([
    Permission.camera,
    Permission.microphone,
    Permission.photos,
  ]);
  
  await PermissionDialog.showResultDialog(context, result: result);
}
```

### 在 Widget 中使用

```dart
class PermissionWidget extends StatefulWidget {
  @override
  State<PermissionWidget> createState() => _PermissionWidgetState();
}

class _PermissionWidgetState extends State<PermissionWidget> {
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
    final result = await _manager.requestCamera();
    setState(() => _hasPermission = result.isGranted);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(_hasPermission ? '已授权' : '未授权'),
        ElevatedButton(
          onPressed: _hasPermission ? null : _requestPermission,
          child: Text('请求权限'),
        ),
      ],
    );
  }
}
```

### 完整工作流程

```dart
Future<void> takePhoto(BuildContext context) async {
  final manager = PermissionManager();
  
  // 1. 检查权限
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
      message: '请在设置中手动开启',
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
    message: '应用需要访问相机以拍摄照片',
  );
  
  if (shouldRequest != true) return;
  
  // 5. 请求权限
  final result = await manager.requestCamera();
  
  // 6. 处理结果
  if (result.isGranted) {
    await _openCamera();
  }
}

Future<void> _openCamera() async {
  // 打开相机的代码
}
```

---

## 平台支持

| 平台 | 状态 | 说明 |
|------|------|------|
| Android | ✅ 完全支持 | API 21+ |
| iOS | ✅ 完全支持 | iOS 10+ |
| Windows | ✅ 部分支持 | 部分权限 |
| Linux | ✅ 部分支持 | 部分权限 |
| macOS | ✅ 完全支持 | macOS 10.14+ |
| Web | ⚠️ 有限支持 | 浏览器限制 |

---

## 常见权限配置

### Android (AndroidManifest.xml)

```xml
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
```

### iOS (Info.plist)

```xml
<!-- 相机 -->
<key>NSCameraUsageDescription</key>
<string>需要访问相机以拍摄照片和录制视频</string>

<!-- 相册 -->
<key>NSPhotoLibraryUsageDescription</key>
<string>需要访问相册以选择照片和视频</string>

<!-- 麦克风 -->
<key>NSMicrophoneUsageDescription</key>
<string>需要访问麦克风以录制音频</string>

<!-- 位置 -->
<key>NSLocationWhenInUseUsageDescription</key>
<string>需要访问位置以提供定位服务</string>

<!-- 联系人 -->
<key>NSContactsUsageDescription</key>
<string>需要访问联系人以选择联系人</string>

<!-- 日历 -->
<key>NSCalendarsUsageDescription</key>
<string>需要访问日历以查看和创建事件</string>

<!-- 蓝牙 -->
<key>NSBluetoothAlwaysUsageDescription</key>
<string>需要访问蓝牙以连接设备</string>
```

---

## 性能提示

### 1. 先检查后请求

```dart
// 推荐：避免不必要的系统对话框
final status = await manager.checkPermission(Permission.camera);
if (!status.isGranted) {
  await manager.requestCamera();
}

// 不推荐：可能重复弹窗
await manager.requestCamera();
```

### 2. 批量请求

```dart
// 推荐：一次请求多个权限
final result = await manager.requestPermissions([
  Permission.camera,
  Permission.microphone,
]);

// 不推荐：多次请求
await manager.requestCamera();
await manager.requestMicrophone();
```

### 3. 缓存权限状态

```dart
// 在合适的时机缓存权限状态
class MyState extends State<MyWidget> {
  PermissionStatusInfo? _cameraStatus;
  
  @override
  void initState() {
    super.initState();
    _checkPermission();
  }
  
  Future<void> _checkPermission() async {
    _cameraStatus = await manager.checkPermission(Permission.camera);
    setState(() {});
  }
}
```

---

## 常见问题

### Q: 如何判断权限是否被永久拒绝？

```dart
final status = await manager.checkPermission(Permission.camera);
if (status.isPermanentlyDenied) {
  // 引导用户去设置
  await manager.openAppSettings();
}
```

### Q: 如何一次请求多个权限？

```dart
final result = await manager.requestPermissions([
  Permission.camera,
  Permission.microphone,
  Permission.photos,
]);

print('授权率: ${result.grantedRate}');
```

### Q: 如何自定义权限名称？

```dart
final result = await manager.requestPermission(
  Permission.camera,
  name: '摄像头',
  description: '用于视频通话',
);
```

### Q: 如何在不同平台显示不同内容？

```dart
import 'dart:io';

if (Platform.isAndroid) {
  // Android 特定代码
} else if (Platform.isIOS) {
  // iOS 特定代码
}
```

---

## 相关链接

- [完整 API 文档](API.md)
- [架构设计](ARCHITECTURE.md)
- [代码风格指南](CODE_STYLE.md)
- [用户指南](USER%20GUIDE.md)
- [贡献指南](../CONTRIBUTING.md)
- [GitHub 仓库](https://github.com/h1s97x/PermissionKit)

---

**文档版本**: 1.0  
**创建日期**: 2026-03-11  
**项目**: permission_kit
