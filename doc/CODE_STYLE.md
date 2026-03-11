# permission_kit 代码风格指南

本文档定义了 permission_kit 项目的代码风格规范。

## 基本原则

1. **一致性**: 保持代码风格一致
2. **可读性**: 代码应该易于理解
3. **简洁性**: 避免不必要的复杂性
4. **可维护性**: 便于后续维护和扩展

---

## Dart 代码风格

### 命名规范

#### 文件命名

使用 `snake_case`（小写下划线）:

```text
✅ 好的示例
permission_manager.dart
permission_dialog.dart
permission_status_info.dart

❌ 不好的示例
PermissionManager.dart
permissionManager.dart
Permission_Manager.dart
```

#### 类命名

使用 `PascalCase`（大驼峰）:

```dart
✅ 好的示例
class PermissionManager {}
class PermissionDialog {}
class PermissionStatusInfo {}

❌ 不好的示例
class permissionManager {}
class permission_manager {}
class PERMISSIONMANAGER {}
```

#### 变量和方法命名

使用 `camelCase`（小驼峰）:

```dart
✅ 好的示例
final manager = PermissionManager();
final result = await manager.requestCamera();
final isGranted = result.isGranted;

Future<PermissionStatusInfo> requestCamera() async { }

❌ 不好的示例
final Manager = PermissionManager();
final Result = await manager.RequestCamera();
final IsGranted = result.IsGranted;

Future<PermissionStatusInfo> RequestCamera() async { }
```

#### 常量命名

使用 `lowerCamelCase`:

```dart
✅ 好的示例
const defaultPermissionName = '未知权限';
const maxRetries = 3;

❌ 不好的示例
const DEFAULT_PERMISSION_NAME = '未知权限';
const MAX_RETRIES = 3;
```

### 代码格式

#### 缩进

使用 2 个空格缩进:

```dart
✅ 好的示例
class PermissionStatusInfo {
  final Permission permission;
  
  PermissionStatusInfo({required this.permission});
}

❌ 不好的示例
class PermissionStatusInfo {
    final Permission permission;  // 4 个空格
    
    PermissionStatusInfo({required this.permission});
}
```

#### 行长度

每行最多 80 个字符，超过时适当换行:

```dart
✅ 好的示例
final result = await manager.requestPermission(
  Permission.camera,
  name: '相机',
  description: '用于拍照和录像',
);

❌ 不好的示例
final result = await manager.requestPermission(Permission.camera, name: '相机', description: '用于拍照和录像');
```

#### 尾随逗号

多行参数列表使用尾随逗号:

```dart
✅ 好的示例
return PermissionStatusInfo(
  permission: permission,
  status: status,
  name: name,  // 尾随逗号
);

❌ 不好的示例
return PermissionStatusInfo(
  permission: permission,
  status: status,
  name: name  // 缺少尾随逗号
);
```

### 类型注解

#### 公共 API

必须显式声明返回类型和参数类型:

```dart
✅ 好的示例
Future<PermissionStatusInfo> requestCamera() async {
  // ...
}

❌ 不好的示例
requestCamera() async {
  // ...
}
```

#### 局部变量

可以使用类型推断:

```dart
✅ 好的示例
final manager = PermissionManager();
final result = await manager.requestCamera();
final isGranted = result.isGranted;

✅ 也可以
final PermissionManager manager = PermissionManager();
final PermissionStatusInfo result = await manager.requestCamera();
final bool isGranted = result.isGranted;
```

### 文档注释

#### 公共 API

所有公共类、方法、属性必须有文档注释:

```dart
✅ 好的示例
/// 权限管理器
///
/// 提供统一的权限请求和检查接口。
class PermissionManager {
  /// 请求相机权限
  ///
  /// 返回包含权限状态的 [PermissionStatusInfo] 对象。
  ///
  /// 示例:
  /// ```dart
  /// final manager = PermissionManager();
  /// final result = await manager.requestCamera();
  /// if (result.isGranted) {
  ///   print('相机权限已授权');
  /// }
  /// ```
  Future<PermissionStatusInfo> requestCamera() async {
    // ...
  }
}
```

#### 私有成员

使用行内注释:

```dart
✅ 好的示例
// 获取权限的显示名称
String _getPermissionName(Permission permission) {
  switch (permission) {
    case Permission.camera:
      return '相机';
    default:
      return '未知权限';
  }
}
```

### 构造函数顺序

构造函数必须在字段定义之后:

```dart
✅ 好的示例
class PermissionStatusInfo {
  final Permission permission;
  final PermissionStatus status;
  
  PermissionStatusInfo({
    required this.permission,
    required this.status,
  });
  
  factory PermissionStatusInfo.fromPermission(Permission permission) {
    return PermissionStatusInfo(
      permission: permission,
      status: PermissionStatus.denied,
    );
  }
}

❌ 不好的示例
class PermissionStatusInfo {
  PermissionStatusInfo({
    required this.permission,
    required this.status,
  });  // 应该在字段之后
  
  final Permission permission;
  final PermissionStatus status;
}
```

---

## Kotlin 代码风格 (Android)

### 命名规范

#### 类命名

使用 `PascalCase`:

```kotlin
✅ 好的示例
class PermissionKitPlugin : FlutterPlugin, MethodCallHandler {
}

❌ 不好的示例
class permissionKitPlugin : FlutterPlugin {
}
```

#### 函数和变量命名

使用 `camelCase`:

```kotlin
✅ 好的示例
private fun checkPermission(permission: String): Boolean {
  val hasPermission = ContextCompat.checkSelfPermission(context, permission)
  return hasPermission == PackageManager.PERMISSION_GRANTED
}

❌ 不好的示例
private fun CheckPermission(permission: String): Boolean {
  val HasPermission = ContextCompat.checkSelfPermission(context, permission)
}
```

### 代码格式

#### 缩进

使用 2 个空格:

```kotlin
✅ 好的示例
override fun onMethodCall(call: MethodCall, result: Result) {
  when (call.method) {
    "requestPermission" -> {
      requestPermission(call, result)
    }
  }
}
```

#### 使用 when 而不是 if-else 链

```kotlin
✅ 好的示例
when (call.method) {
  "requestPermission" -> requestPermission(call, result)
  "checkPermission" -> checkPermission(call, result)
  else -> result.notImplemented()
}

❌ 不好的示例
if (call.method == "requestPermission") {
  requestPermission(call, result)
} else if (call.method == "checkPermission") {
  checkPermission(call, result)
} else {
  result.notImplemented()
}
```

---

## Swift 代码风格 (iOS)

### 命名规范

#### 类命名

使用 `PascalCase`:

```swift
✅ 好的示例
class PermissionKitPlugin: NSObject, FlutterPlugin {
}

❌ 不好的示例
class permissionKitPlugin: NSObject {
}
```

#### 函数和变量命名

使用 `camelCase`:

```swift
✅ 好的示例
private func checkPermission(_ permission: String) -> Bool {
  let hasPermission = checkAuthorizationStatus(permission)
  return hasPermission
}

❌ 不好的示例
private func CheckPermission(_ permission: String) -> Bool {
  let HasPermission = checkAuthorizationStatus(permission)
}
```

---

## 最佳实践

### 1. 使用 const

尽可能使用 `const`:

```dart
✅ 好的示例
const defaultPermissionName = '未知权限';

❌ 不好的示例
final defaultPermissionName = '未知权限';
```

### 2. 空安全

正确使用可空类型:

```dart
✅ 好的示例
final name = result.name;
if (name != null) {
  print('权限名称: $name');
}

// 或使用 ?.
print('权限名称: ${result.name ?? "未知"}');

❌ 不好的示例
final name = result.name!;  // 可能崩溃
print('权限名称: $name');
```

### 3. 异步处理

使用 async/await:

```dart
✅ 好的示例
Future<PermissionStatusInfo> requestCamera() async {
  final status = await Permission.camera.request();
  return PermissionStatusInfo(
    permission: Permission.camera,
    status: status,
    name: '相机',
    description: '用于拍照和录像',
  );
}

❌ 不好的示例
Future<PermissionStatusInfo> requestCamera() {
  return Permission.camera.request().then((status) {
    return PermissionStatusInfo(
      permission: Permission.camera,
      status: status,
      name: '相机',
      description: '用于拍照和录像',
    );
  });
}
```

### 4. 错误处理

明确处理异常:

```dart
✅ 好的示例
Future<PermissionStatusInfo> requestCamera() async {
  try {
    final status = await Permission.camera.request();
    return PermissionStatusInfo(
      permission: Permission.camera,
      status: status,
      name: '相机',
      description: '用于拍照和录像',
    );
  } catch (e) {
    debugPrint('Failed to request camera permission: $e');
    return PermissionStatusInfo(
      permission: Permission.camera,
      status: PermissionStatus.denied,
      name: '相机',
      description: '用于拍照和录像',
    );
  }
}

❌ 不好的示例
Future<PermissionStatusInfo> requestCamera() async {
  final status = await Permission.camera.request();
  return PermissionStatusInfo(
    permission: Permission.camera,
    status: status,
    name: '相机',
    description: '用于拍照和录像',
  );  // 未处理异常
}
```

### 5. 使用命名参数

```dart
✅ 好的示例
class PermissionStatusInfo {
  PermissionStatusInfo({
    required this.permission,
    required this.status,
    required this.name,
    required this.description,
  });
  
  final Permission permission;
  final PermissionStatus status;
  final String name;
  final String description;
}

// 使用
final info = PermissionStatusInfo(
  permission: Permission.camera,
  status: PermissionStatus.granted,
  name: '相机',
  description: '用于拍照',
);

❌ 不好的示例
class PermissionStatusInfo {
  PermissionStatusInfo(
    this.permission,
    this.status,
    this.name,
    this.description,
  );
  
  final Permission permission;
  final PermissionStatus status;
  final String name;
  final String description;
}

// 使用 - 不清楚每个参数的含义
final info = PermissionStatusInfo(
  Permission.camera,
  PermissionStatus.granted,
  '相机',
  '用于拍照',
);
```

### 6. 提供便捷 getter

```dart
✅ 好的示例
class PermissionStatusInfo {
  final PermissionStatus status;
  
  // 便捷 getter
  bool get isGranted => status == PermissionStatus.granted;
  bool get isDenied => status == PermissionStatus.denied;
  bool get isPermanentlyDenied => status == PermissionStatus.permanentlyDenied;
}

// 使用
if (info.isGranted) {
  print('权限已授权');
}
```

---

## 工具

### 格式化

```bash
# 格式化所有文件
dart format .

# 检查格式（不修改）
dart format --output=none --set-exit-if-changed .
```

### 分析

```bash
# 运行代码分析
flutter analyze

# 修复可自动修复的问题
dart fix --apply
```

### 测试

```bash
# 运行所有测试
flutter test

# 运行特定测试
flutter test test/permission_manager_test.dart

# 生成覆盖率报告
flutter test --coverage
```

---

## 提交规范

遵循 [Conventional Commits](https://www.conventionalcommits.org/)。

### 提交消息格式

```text
<类型>(<范围>): <简短描述>

[可选的详细描述]

[可选的 Footer]
```

### 类型

- `feat`: 新功能
- `fix`: 修复 bug
- `docs`: 文档更新
- `style`: 代码格式（不影响功能）
- `refactor`: 重构
- `test`: 测试相关
- `chore`: 构建/工具相关

### 示例

```text
feat(dialog): 添加自定义权限对话框

- 添加 showCustomDialog 方法
- 支持自定义样式
- 添加单元测试

Closes #123
```

```text
fix(manager): 修复永久拒绝判断错误

修复 isPermanentlyDenied 方法判断不正确的问题。

Fixes #456
```

```text
docs(api): 更新 API 文档

更新 requestCamera 方法的文档说明。
```

---

## 代码审查清单

在提交代码前，请检查：

- [ ] 代码遵循命名规范
- [ ] 使用了正确的缩进和格式
- [ ] 公共 API 有完整的文档注释
- [ ] 处理了所有可能的异常
- [ ] 使用了类型安全的代码
- [ ] 添加了必要的测试
- [ ] 运行 `flutter analyze` 无错误
- [ ] 运行 `flutter test` 所有测试通过
- [ ] 提交消息符合规范

---

**文档版本**: 1.0  
**创建日期**: 2026-03-11  
**项目**: permission_kit
