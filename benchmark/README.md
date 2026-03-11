# Permission Kit Benchmark

性能基准测试工具，用于评估 permission_kit 的性能表现。

## 运行方式

由于 permission_kit 是 Flutter 插件，基准测试必须在 Flutter 环境中运行。

### 方法 1：在示例应用中运行（推荐）

```bash
# 进入示例应用目录
cd example

# 在设备或模拟器上运行示例应用
flutter run

# 在应用中查看性能数据
```

### 方法 2：使用 Flutter Test

```bash
# 将 benchmark 作为集成测试运行
flutter test integration_test/benchmark_test.dart
```

### 方法 3：创建独立的 benchmark 应用

如需运行独立的 benchmark，需要创建一个完整的 Flutter 应用：

```bash
# 创建 benchmark 应用
flutter create benchmark_app
cd benchmark_app

# 添加依赖到 pubspec.yaml
# dependencies:
#   permission_kit:
#     path: ../

# 将 benchmark 代码复制到 lib/main.dart
# 然后运行
flutter run
```

**注意**: `dart run benchmark/permission_kit_benchmark.dart` 无法工作，因为 Flutter 插件需要 Flutter 框架支持。

## 测试项目

### 1. 权限状态检查基准测试
测试检查单个和多个权限状态的性能。

### 2. 权限请求基准测试
测试请求单个和多个权限的性能（模拟环境）。

### 3. 重复检查基准测试
测试重复检查同一权限的性能，用于评估缓存效果。

### 4. 并发检查基准测试
测试多个并发权限检查的处理性能。

### 5. 批量权限操作基准测试
测试批量检查和请求多个权限的性能。

## 性能指标

- **ms/op**: 每次操作的平均耗时（毫秒）
- **iterations**: 测试迭代次数
- **concurrent**: 并发调用数量
- **permissions**: 批量操作的权限数量

## 注意事项

1. **基准测试需要在真实设备或模拟器上运行**，某些功能在纯 Dart 环境中可能无法正常工作
2. **权限请求需要用户交互**，基准测试中的请求操作仅测试 API 调用性能，不包含用户交互时间
3. 测试结果会受到设备性能、系统负载等因素影响
4. 建议在相同环境下多次运行以获得稳定的结果
5. 某些平台特定功能可能在不同平台上表现不同
6. 集成测试版本的迭代次数已优化，避免超时问题

## 示例输出

```
=== permission_kit Performance Benchmark ===

--- Permission Status Check Benchmark ---
  Check single permission: 5.23 ms/op (100 iterations)
  Check multiple permissions (5): 12.45 ms/op (100 iterations)

--- Permission Request Benchmark ---
  Request single permission: 8.34 ms/op (50 iterations)
  Request multiple permissions (5): 25.67 ms/op (50 iterations)

--- Repeated Checks Benchmark ---
  Repeated permission checks: 4.123 ms/op (1000 iterations)

--- Concurrent Checks Benchmark ---
  Concurrent permission checks: 5.50 ms/call (10 concurrent)
  Total time: 55 ms

--- Batch Operations Benchmark ---
  Batch check 10 permissions: 18.50 ms/op (50 iterations)
  Batch request 10 permissions: 45.20 ms/op (20 iterations)

=== Benchmark Complete ===
```
