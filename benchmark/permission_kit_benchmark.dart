// ignore_for_file: avoid_print

/// Benchmark tests for permission_kit.
///
/// Run with: dart run benchmark/permission_kit_benchmark.dart
library;

import 'dart:async';
import 'package:permission_handler/permission_handler.dart';

void main() async {
  print('=== permission_kit Performance Benchmark ===\n');

  // Run benchmarks
  await benchmarkPermissionStatusCheck();
  await benchmarkPermissionRequest();
  await benchmarkRepeatedChecks();
  await benchmarkConcurrentChecks();
  await benchmarkBatchOperations();

  print('\n=== Benchmark Complete ===');
}

/// Benchmark: 检查权限状态的性能
Future<void> benchmarkPermissionStatusCheck() async {
  print('--- Permission Status Check Benchmark ---');

  // 单个权限检查
  var stopwatch = Stopwatch()..start();
  const iterations = 100;

  for (int i = 0; i < iterations; i++) {
    try {
      await Permission.camera.status;
    } catch (e) {
      // 忽略错误（在非平台环境中可能失败）
    }
  }

  stopwatch.stop();
  final avgTime = stopwatch.elapsedMilliseconds / iterations;
  print(
    '  Check single permission: ${avgTime.toStringAsFixed(2)} ms/op ($iterations iterations)',
  );

  // 多个权限检查
  stopwatch = Stopwatch()..start();
  const permissions = [
    Permission.camera,
    Permission.microphone,
    Permission.photos,
    Permission.location,
    Permission.notification,
  ];

  for (int i = 0; i < iterations; i++) {
    try {
      await Future.wait(permissions.map((p) => p.status));
    } catch (e) {
      // 忽略错误
    }
  }

  stopwatch.stop();
  final avgTimeMultiple = stopwatch.elapsedMilliseconds / iterations;
  print(
    '  Check multiple permissions (${permissions.length}): ${avgTimeMultiple.toStringAsFixed(2)} ms/op ($iterations iterations)',
  );
  print('');
}

/// Benchmark: 请求权限的性能
Future<void> benchmarkPermissionRequest() async {
  print('--- Permission Request Benchmark ---');

  const iterations = 50; // 减少迭代次数，因为请求操作较慢

  // 单个权限请求
  var stopwatch = Stopwatch()..start();

  for (int i = 0; i < iterations; i++) {
    try {
      await Permission.camera.request();
    } catch (e) {
      // 忽略错误
    }
  }

  stopwatch.stop();
  final avgTime = stopwatch.elapsedMilliseconds / iterations;
  print(
    '  Request single permission: ${avgTime.toStringAsFixed(2)} ms/op ($iterations iterations)',
  );

  // 多个权限请求
  stopwatch = Stopwatch()..start();
  const permissions = [
    Permission.camera,
    Permission.microphone,
    Permission.photos,
    Permission.location,
    Permission.notification,
  ];

  for (int i = 0; i < iterations; i++) {
    try {
      await permissions.request();
    } catch (e) {
      // 忽略错误
    }
  }

  stopwatch.stop();
  final avgTimeMultiple = stopwatch.elapsedMilliseconds / iterations;
  print(
    '  Request multiple permissions (${permissions.length}): ${avgTimeMultiple.toStringAsFixed(2)} ms/op ($iterations iterations)',
  );
  print('');
}

/// Benchmark: 重复检查的性能（测试缓存效果）
Future<void> benchmarkRepeatedChecks() async {
  print('--- Repeated Checks Benchmark ---');

  const iterations = 1000;

  final stopwatch = Stopwatch()..start();
  for (int i = 0; i < iterations; i++) {
    try {
      await Permission.camera.status;
    } catch (e) {
      // 忽略错误
    }
  }
  stopwatch.stop();

  final avgTime = stopwatch.elapsedMilliseconds / iterations;
  print(
    '  Repeated permission checks: ${avgTime.toStringAsFixed(3)} ms/op ($iterations iterations)',
  );
  print('');
}

/// Benchmark: 并发检查的性能
Future<void> benchmarkConcurrentChecks() async {
  print('--- Concurrent Checks Benchmark ---');

  const concurrentCalls = 10;

  final stopwatch = Stopwatch()..start();

  try {
    await Future.wait([
      for (int i = 0; i < concurrentCalls; i++) Permission.camera.status,
    ]);
  } catch (e) {
    // 忽略错误
  }

  stopwatch.stop();

  final avgTime = stopwatch.elapsedMilliseconds / concurrentCalls;
  print(
    '  Concurrent permission checks: ${avgTime.toStringAsFixed(2)} ms/call ($concurrentCalls concurrent)',
  );
  print('  Total time: ${stopwatch.elapsedMilliseconds} ms');
  print('');
}

/// Benchmark: 批量操作性能
Future<void> benchmarkBatchOperations() async {
  print('--- Batch Operations Benchmark ---');

  const permissions = [
    Permission.camera,
    Permission.microphone,
    Permission.photos,
    Permission.location,
    Permission.notification,
    Permission.contacts,
    Permission.calendarFullAccess,
    Permission.storage,
    Permission.bluetooth,
    Permission.phone,
  ];

  // 批量检查
  var stopwatch = Stopwatch()..start();
  const checkIterations = 50;

  for (int i = 0; i < checkIterations; i++) {
    try {
      await Future.wait(permissions.map((p) => p.status));
    } catch (e) {
      // 忽略错误
    }
  }

  stopwatch.stop();
  final avgCheckTime = stopwatch.elapsedMilliseconds / checkIterations;
  print(
    '  Batch check ${permissions.length} permissions: ${avgCheckTime.toStringAsFixed(2)} ms/op ($checkIterations iterations)',
  );

  // 批量请求
  stopwatch = Stopwatch()..start();
  const requestIterations = 20;

  for (int i = 0; i < requestIterations; i++) {
    try {
      await permissions.request();
    } catch (e) {
      // 忽略错误
    }
  }

  stopwatch.stop();
  final avgRequestTime = stopwatch.elapsedMilliseconds / requestIterations;
  print(
    '  Batch request ${permissions.length} permissions: ${avgRequestTime.toStringAsFixed(2)} ms/op ($requestIterations iterations)',
  );
  print('');
}
