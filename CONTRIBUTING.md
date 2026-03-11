# 贡献指南

感谢您对 Permission Kit 项目的关注！本指南将帮助您为项目做出贡献。

[English Version](CONTRIBUTING_EN.md)

## 架构概览

```text
permission_kit/
├── lib/
│   ├── permission_kit.dart              # 主导出文件
│   └── src/
│       ├── permission_manager.dart      # 主 API 类
│       ├── permission_dialog.dart       # 对话框辅助类
│       ├── models/                      # 数据模型
│       │   ├── permission_status_info.dart
│       │   └── permission_request_result.dart
│       └── utils/                       # 工具类
│           └── permission_utils.dart
│
├── android/                             # Android 平台代码（Kotlin）
│   └── src/main/kotlin/
│       └── PermissionKitPlugin.kt
│
├── ios/                                 # iOS 平台代码（Swift）
│   └── Classes/
│       └── PermissionKitPlugin.swift
│
└── example/                             # 示例应用
    └── lib/main.dart
```

## 添加新的权限类型

### 步骤 1：检查 permission_handler 支持

首先确认 [permission_handler](https://pub.dev/packages/permission_handler) 是否已支持该权限类型。

### 步骤 2：添加快捷方法

在 `lib/src/permission_manager.dart` 中添加新的快捷方法：

```dart
/// 请求新权限
Future<PermissionStatusInfo> requestNewPermission({
  String? name,
  String? description,
}) async {
  return requestPermission(
    Permission.newPermission,
    name: name ?? '新权限',
    description: description ?? '应用需要访问新权限',
  );
}
```

### 步骤 3：更新文档

在 README.md 中添加新权限的说明和使用示例。

### 步骤 4：添加示例

在 `example/lib/main.dart` 中添加新权限的演示。

### 步骤 5：添加测试

创建相应的测试文件验证新功能。

## 改进对话框功能

### 添加新的对话框类型

在 `lib/src/permission_dialog.dart` 中添加新的静态方法：

```dart
/// 显示自定义对话框
static Future<bool?> showCustomDialog(
  BuildContext context, {
  required String title,
  required String message,
  String? confirmText,
  String? cancelText,
}) async {
  return showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(cancelText ?? '取消'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(confirmText ?? '确定'),
        ),
      ],
    ),
  );
}
```

## 代码风格指南

### Dart 代码

- 遵循 [Effective Dart](https://dart.dev/guides/language/effective-dart) 指南
- 使用 `dart format` 格式化代码
- 运行 `flutter analyze` 检查问题
- 为公共 API 添加文档注释
- 使用有意义的变量和方法名
- 保持方法简洁，单一职责

### Kotlin 代码（Android）

- 遵循 Kotlin 编码规范
- 使用空安全
- 为公共方法添加 KDoc 注释
- 适当处理异常

### Swift 代码（iOS）

- 遵循 Swift 编码规范
- 使用可选类型处理空值
- 为公共方法添加文档注释
- 适当处理错误

## 测试

### 单元测试

```bash
flutter test
```

### 集成测试

```bash
cd example
flutter test integration_test/
```

### 在真实设备上测试

```bash
cd example
flutter run
```

## Pull Request 流程

1. Fork 仓库
2. 创建功能分支：`git checkout -b feature/new-feature`
3. 进行修改
4. 为新功能添加测试
5. 确保所有测试通过：`flutter test`
6. 确保代码分析通过：`flutter analyze`
7. 格式化代码：`dart format .`
8. 提交并附上描述性消息：`git commit -m "feat: 添加新功能"`
9. 推送到您的 fork：`git push origin feature/new-feature`
10. 创建 Pull Request

### 提交消息格式

遵循 [Conventional Commits](https://www.conventionalcommits.org/)：

```text
<类型>(<范围>): <主题>

<正文>

<页脚>
```

类型：

- `feat`: 新功能
- `fix`: Bug 修复
- `docs`: 文档变更
- `style`: 代码格式变更
- `refactor`: 代码重构
- `test`: 添加或更新测试
- `chore`: 维护任务
- `perf`: 性能优化

示例：

```text
feat(dialog): 添加自定义权限对话框
fix(android): 修正 Android 13+ 上的通知权限请求
docs: 更新快速入门指南
perf(manager): 优化批量权限检查性能
```

## 报告问题

在提交 issue 时，请包含：

- 问题的清晰描述
- 复现步骤
- 预期行为和实际行为
- Flutter 版本和平台信息
- 相关的错误日志或截图

## 功能请求

欢迎提出新功能建议！请在 issue 中说明：

- 功能的用途和场景
- 预期的 API 设计
- 是否愿意实现该功能

## 获取帮助

- 查看现有 [issues](https://github.com/h1s97x/PermissionKit/issues)
- 阅读 [文档](https://pub.dev/documentation/permission_kit/latest/)
- 在 [discussions](https://github.com/h1s97x/PermissionKit/discussions) 提问

## 行为准则

- 尊重和包容所有贡献者
- 提供建设性的反馈
- 关注对社区最有利的事情
- 对其他社区成员表现出同理心
- 避免使用冒犯性语言

## 许可证

通过贡献，您同意您的贡献将在 MIT 许可证下授权。

## 致谢

贡献者将在以下位置获得认可：

- `AUTHORS` 文件
- 发布说明
- 项目 README

感谢您为 Permission Kit 做出贡献！🎉
