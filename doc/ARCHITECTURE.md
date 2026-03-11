# permission_kit 架构设计

本文档描述 permission_kit 项目的架构设计原则和实现方案。

## 目录

1. [设计原则](#设计原则)
2. [目录结构](#目录结构)
3. [模块划分](#模块划分)
4. [依赖关系](#依赖关系)
5. [扩展指南](#扩展指南)

---

## 设计原则

### 1. 简单易用

提供简单直观的 API，开发者可以快速集成和使用。

**优势**:

- 快速上手
- 减少学习成本
- 降低出错概率

**示例**:

```dart
// 创建管理器实例
final manager = PermissionManager();

// 一行代码请求权限
final result = await manager.requestCamera();
```

### 2. 跨平台一致性

所有平台提供统一的 API 接口，返回相同的数据结构。

**实现**:

- 统一的 Dart API 层
- 统一的数据模型
- 基于 permission_handler 的跨平台支持

### 3. 类型安全

使用强类型的数据模型，避免运行时错误。

**实现**:

- 所有数据模型都有明确的类型定义
- 使用可空类型处理可能缺失的数据
- 提供便捷的 getter 方法

### 4. 用户友好

提供内置的对话框和引导流程，提升用户体验。

**实现**:

- 预设的权限说明对话框
- 永久拒绝引导对话框
- 批量权限请求对话框
- 结果展示对话框

### 5. 可扩展性

易于添加新的权限类型和自定义对话框。

**实现**:

- 模块化的代码结构
- 清晰的接口定义
- 详细的扩展文档

---

## 目录结构

```text
permission_kit/
├── lib/
│   ├── permission_kit.dart              # 主导出文件
│   └── src/
│       ├── permission_manager.dart      # 核心 API 实现
│       ├── permission_dialog.dart       # 对话框辅助类
│       ├── models/                      # 数据模型
│       │   ├── permission_status_info.dart
│       │   └── permission_request_result.dart
│       └── utils/                       # 工具类
│           └── permission_utils.dart
├── android/                             # Android 平台实现
│   └── src/main/kotlin/.../
│       └── PermissionKitPlugin.kt       # Kotlin 实现
├── ios/                                 # iOS 平台实现
│   └── Classes/
│       └── PermissionKitPlugin.swift    # Swift 实现
├── test/                                # 单元测试
├── example/                             # 示例应用
├── benchmark/                           # 性能测试
└── doc/                                 # 文档
```

---

## 模块划分

### Dart API 层

**职责**:

- 提供公共 API 接口
- 封装 permission_handler 调用
- 数据模型的创建和管理
- 异常处理

**核心类**:

#### PermissionManager

主 API 类，提供所有权限管理方法。

```dart
class PermissionManager {
  // 请求权限
  Future<PermissionStatusInfo> requestPermission(Permission permission);
  Future<PermissionRequestResult> requestPermissions(List<Permission> permissions);
  
  // 检查权限
  Future<PermissionStatusInfo> checkPermission(Permission permission);
  Future<List<PermissionStatusInfo>> checkPermissions(List<Permission> permissions);
  
  // 快捷方法
  Future<PermissionStatusInfo> requestCamera();
  Future<PermissionStatusInfo> requestPhotos();
  Future<PermissionStatusInfo> requestMicrophone();
  // ... 更多快捷方法
  
  // 辅助方法
  Future<bool> openAppSettings();
  Future<bool> isPermanentlyDenied(Permission permission);
  Future<bool> shouldShowRationale(Permission permission);
  Future<bool> isServiceEnabled(Permission permission);
}
```

### 对话框层

**职责**:

- 提供预设的对话框样式
- 处理用户交互
- 返回用户选择结果

**核心类**:

#### PermissionDialog

对话框辅助类，提供静态方法。

```dart
class PermissionDialog {
  // 权限说明对话框
  static Future<bool?> showRationaleDialog(BuildContext context, {...});
  
  // 永久拒绝对话框
  static Future<bool?> showPermanentlyDeniedDialog(BuildContext context, {...});
  
  // 多权限请求对话框
  static Future<bool?> showMultiplePermissionsDialog(BuildContext context, {...});
  
  // 结果展示对话框
  static Future<void> showResultDialog(BuildContext context, {...});
}
```

### 数据模型层

**职责**:

- 定义权限信息的数据结构
- 提供便捷的 getter 方法
- 封装权限状态逻辑

**核心模型**:

#### PermissionStatusInfo

单个权限的状态信息。

```dart
class PermissionStatusInfo {
  final Permission permission;
  final PermissionStatus status;
  final String name;
  final String description;
  final DateTime timestamp;
  
  bool get isGranted;
  bool get isDenied;
  bool get isPermanentlyDenied;
  bool get needsRequest;
}
```

#### PermissionRequestResult

批量权限请求的结果。

```dart
class PermissionRequestResult {
  final List<PermissionStatusInfo> permissions;
  final DateTime timestamp;
  
  bool get allGranted;
  List<PermissionStatusInfo> get granted;
  List<PermissionStatusInfo> get denied;
  List<PermissionStatusInfo> get permanentlyDenied;
  double get grantedRate;
}
```

---

## 依赖关系

### 核心依赖

#### permission_handler

用于跨平台权限管理。

**功能**:

- 权限请求
- 权限状态检查
- 打开应用设置
- 服务状态检查

**使用**:

```dart
import 'package:permission_handler/permission_handler.dart';

// 请求权限
final status = await Permission.camera.request();

// 检查权限
final status = await Permission.camera.status;

// 打开设置
await openAppSettings();
```

---

## 数据流

```text
┌─────────────┐
│   Flutter   │
│     App     │
└──────┬──────┘
       │
       │ 调用 API
       ▼
┌─────────────────┐
│PermissionManager│
│   (Dart API)    │
└──────┬──────────┘
       │
       │ 使用
       ▼
┌─────────────────┐
│permission_handler│
│   (第三方包)     │
└──────┬──────────┘
       │
       │ 平台通道
       ▼
┌─────────────────┐
│  Platform Code  │
│ (Kotlin / Swift)│
└──────┬──────────┘
       │
       │ 系统 API
       ▼
┌─────────────────┐
│  Operating      │
│    System       │
└─────────────────┘
```

---

## 扩展指南

### 添加新的快捷方法

假设要添加 "传感器权限"：

#### 步骤 1: 在 PermissionManager 中添加方法

在 `lib/src/permission_manager.dart` 中添加:

```dart
/// 请求传感器权限
Future<PermissionStatusInfo> requestSensors({
  String? name,
  String? description,
}) async {
  return requestPermission(
    Permission.sensors,
    name: name ?? '传感器',
    description: description ?? '应用需要访问传感器',
  );
}
```

#### 步骤 2: 更新文档

在 README.md 和 API.md 中添加新方法的说明。

#### 步骤 3: 添加示例

在 `example/lib/main.dart` 中添加新权限的演示。

#### 步骤 4: 添加测试

创建相应的测试文件验证新功能。

### 自定义对话框样式

#### 创建自定义对话框

```dart
class CustomPermissionDialog {
  static Future<bool?> showCustomDialog(
    BuildContext context, {
    required String title,
    required String message,
  }) async {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Row(
          children: [
            Icon(Icons.security, color: Colors.blue),
            SizedBox(width: 8),
            Text(title),
          ],
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('取消'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('授权'),
          ),
        ],
      ),
    );
  }
}
```

#### 使用自定义对话框

```dart
final shouldRequest = await CustomPermissionDialog.showCustomDialog(
  context,
  title: '需要相机权限',
  message: '应用需要访问相机',
);

if (shouldRequest == true) {
  await manager.requestCamera();
}
```

---

## 性能优化

### 1. 缓存权限状态

```dart
class PermissionManager {
  final Map<Permission, PermissionStatusInfo> _cache = {};
  
  Future<PermissionStatusInfo> checkPermission(
    Permission permission,
  ) async {
    // 检查缓存
    if (_cache.containsKey(permission)) {
      final cached = _cache[permission]!;
      // 如果缓存时间小于 1 秒，直接返回
      if (DateTime.now().difference(cached.timestamp).inSeconds < 1) {
        return cached;
      }
    }
    
    // 获取最新状态
    final status = await permission.status;
    final info = PermissionStatusInfo(
      permission: permission,
      status: status,
      name: _getPermissionName(permission),
      description: _getPermissionDescription(permission),
    );
    
    // 更新缓存
    _cache[permission] = info;
    
    return info;
  }
}
```

### 2. 批量请求优化

```dart
Future<PermissionRequestResult> requestPermissions(
  List<Permission> permissions,
) async {
  // 使用 permission_handler 的批量请求
  final statuses = await permissions.request();
  
  // 转换为 PermissionStatusInfo
  final results = statuses.entries.map((entry) {
    return PermissionStatusInfo(
      permission: entry.key,
      status: entry.value,
      name: _getPermissionName(entry.key),
      description: _getPermissionDescription(entry.key),
    );
  }).toList();
  
  return PermissionRequestResult(permissions: results);
}
```

### 3. 避免重复检查

```dart
// 推荐：先检查再请求
final status = await manager.checkPermission(Permission.camera);
if (!status.isGranted) {
  await manager.requestCamera();
}

// 不推荐：直接请求（会触发系统对话框）
await manager.requestCamera();
```

---

## 错误处理

### 异常处理策略

1. **捕获异常**: 所有方法都捕获异常并返回安全的默认值
2. **日志记录**: 使用 `debugPrint` 记录错误信息
3. **优雅降级**: 返回安全的默认值而不是抛出异常

**示例**:

```dart
Future<PermissionStatusInfo> requestPermission(
  Permission permission,
) async {
  try {
    final status = await permission.request();
    return PermissionStatusInfo(
      permission: permission,
      status: status,
      name: _getPermissionName(permission),
      description: _getPermissionDescription(permission),
    );
  } catch (e) {
    debugPrint('Failed to request permission: $e');
    return PermissionStatusInfo(
      permission: permission,
      status: PermissionStatus.denied,
      name: _getPermissionName(permission),
      description: _getPermissionDescription(permission),
    );
  }
}
```

---

## 测试策略

### 单元测试

测试数据模型和业务逻辑：

```dart
test('PermissionStatusInfo.isGranted 正确判断', () {
  final info = PermissionStatusInfo(
    permission: Permission.camera,
    status: PermissionStatus.granted,
    name: '相机',
    description: '用于拍照',
  );
  
  expect(info.isGranted, true);
  expect(info.isDenied, false);
});
```

### Widget 测试

测试对话框显示：

```dart
testWidgets('showRationaleDialog 显示正确内容', (tester) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Builder(
        builder: (context) {
          return ElevatedButton(
            onPressed: () {
              PermissionDialog.showRationaleDialog(
                context,
                title: '测试标题',
                message: '测试消息',
              );
            },
            child: Text('显示对话框'),
          );
        },
      ),
    ),
  );
  
  await tester.tap(find.text('显示对话框'));
  await tester.pumpAndSettle();
  
  expect(find.text('测试标题'), findsOneWidget);
  expect(find.text('测试消息'), findsOneWidget);
});
```

### 集成测试

测试实际的权限请求：

```dart
testWidgets('requestCamera 返回有效结果', (tester) async {
  final manager = PermissionManager();
  final result = await manager.requestCamera();
  
  expect(result, isNotNull);
  expect(result.permission, Permission.camera);
});
```

---

## 最佳实践

### 1. 先检查后请求

```dart
// 推荐
final status = await manager.checkPermission(Permission.camera);
if (!status.isGranted) {
  await manager.requestCamera();
}

// 不推荐
await manager.requestCamera();  // 可能重复弹窗
```

### 2. 处理永久拒绝

```dart
// 推荐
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

// 不推荐
await manager.requestCamera();  // 永久拒绝后无效
```

### 3. 提供权限说明

```dart
// 推荐
final shouldRequest = await PermissionDialog.showRationaleDialog(
  context,
  title: '需要相机权限',
  message: '应用需要访问相机以拍摄照片',
);

if (shouldRequest == true) {
  await manager.requestCamera();
}

// 不推荐
await manager.requestCamera();  // 没有说明，用户可能拒绝
```

### 4. 批量请求相关权限

```dart
// 推荐
final result = await manager.requestPermissions([
  Permission.camera,
  Permission.microphone,
  Permission.storage,
]);

// 不推荐
await manager.requestCamera();
await manager.requestMicrophone();
await manager.requestStorage();
```

---

## 总结

permission_kit 的架构设计遵循以下原则：

1. **简单易用**: 提供直观的 API
2. **跨平台一致**: 统一的接口和数据结构
3. **类型安全**: 强类型的数据模型
4. **用户友好**: 内置对话框和引导流程
5. **可扩展**: 易于添加新功能

这种设计为项目的长期发展和维护奠定了坚实的基础。

---

**文档版本**: 1.0  
**创建日期**: 2026-03-11  
**项目**: permission_kit
