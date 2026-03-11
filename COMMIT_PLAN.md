# permission_kit 项目提交方案

## 提交原则

1. **清晰明确**: 提交信息清楚说明"做了什么"以及"为什么这么做"
2. **原子性**: 每次提交只包含一个逻辑变更
3. **格式化**: 采用统一的格式，方便工具解析和生成 CHANGELOG

## 详细提交方案（共约 25 个原子化提交）

### 第一阶段：项目基础配置（5 个提交）

#### 1. 项目配置文件

```bash
git commit -m "chore: 添加项目配置文件

- 添加 pubspec.yaml 定义项目元数据和依赖
- 配置 Flutter SDK 约束 >=3.0.0
- 配置 permission_handler ^11.0.0 依赖
- 配置项目主页和仓库地址"
```

#### 2. Git 忽略规则

```bash
git commit -m "chore: 添加 Git 忽略规则

- 添加 .gitignore 排除构建产物
- 排除 IDE 配置文件
- 排除临时文件和缓存"
```

#### 3. 代码分析配置

```bash
git commit -m "chore: 添加代码分析配置

- 添加 analysis_options.yaml
- 启用 flutter_lints 规则集
- 配置严格的代码质量检查"
```

#### 4. Flutter 元数据

```bash
git commit -m "chore: 添加 Flutter 元数据

- 添加 .metadata 文件
- 记录项目版本信息"
```

#### 5. CI/CD 配置

```bash
git commit -m "ci: 添加 CI/CD 配置

- 添加 .github/workflows/dart.yml
- 配置自动化测试流程
- 配置代码格式检查
- 配置代码分析
- 配置测试覆盖率上传"
```

### 第二阶段：许可证（1 个提交）

#### 6. MIT 许可证

```bash
git commit -m "docs: 添加 MIT 许可证

- 添加 LICENSE 文件
- 声明开源协议为 MIT"
```

### 第三阶段：数据模型实现（2 个提交）

#### 7. PermissionStatusInfo 模型

```bash
git commit -m "feat(models): 添加 PermissionStatusInfo 数据模型

- 实现 PermissionStatusInfo 类
- 包含权限类型、状态、名称、描述
- 实现便捷 getter（isGranted、isDenied、isPermanentlyDenied）
- 实现 JSON 序列化和反序列化
- 添加 timestamp 时间戳"
```

#### 8. PermissionRequestResult 模型

```bash
git commit -m "feat(models): 添加 PermissionRequestResult 数据模型

- 实现 PermissionRequestResult 类
- 聚合多个权限状态
- 自动计算授权率
- 实现便捷 getter（allGranted、granted、denied）
- 实现 JSON 序列化和反序列化
- 添加 timestamp 时间戳"
```

### 第四阶段：核心 API 实现（2 个提交）

#### 9. PermissionManager 主 API

```bash
git commit -m "feat(api): 实现 PermissionManager 主 API

- 添加 PermissionManager 类
- 实现 requestPermission() 方法
- 实现 requestPermissions() 批量请求方法
- 实现 checkPermission() 方法
- 实现 checkPermissions() 批量检查方法
- 实现快捷方法（requestCamera、requestPhotos 等）
- 实现辅助方法（openAppSettings、isPermanentlyDenied）
- 集成 permission_handler
- 添加异常处理和日志记录"
```

#### 10. PermissionDialog 对话框辅助类

```bash
git commit -m "feat(ui): 实现 PermissionDialog 对话框辅助类

- 添加 PermissionDialog 类
- 实现 showRationaleDialog() 权限说明对话框
- 实现 showPermanentlyDeniedDialog() 永久拒绝对话框
- 实现 showMultiplePermissionsDialog() 多权限请求对话框
- 实现 showResultDialog() 结果展示对话框
- 提供统一的对话框样式"
```

### 第五阶段：API 导出（1 个提交）

#### 11. API 统一导出

```bash
git commit -m "feat(api): 添加 API 统一导出

- 添加 permission_kit.dart 导出文件
- 导出 PermissionManager 主类
- 导出 PermissionDialog 对话框类
- 导出所有数据模型
- 简化 API 使用"
```

### 第六阶段：Android 平台实现（1 个提交）

#### 12. Android 插件实现

```bash
git commit -m "feat(android): 实现 Android 插件

- 添加 build.gradle.kts 构建配置
- 添加 AndroidManifest.xml
- 实现 PermissionKitPlugin 类
- 配置 Kotlin 编译选项
- 配置插件注册"
```

### 第七阶段：iOS 平台实现（1 个提交）

#### 13. iOS 插件实现

```bash
git commit -m "feat(ios): 实现 iOS 插件

- 添加 PermissionKitPlugin.swift
- 实现 FlutterPlugin 接口
- 配置插件注册
- 添加 podspec 配置"
```

### 第八阶段：测试（2 个提交）

#### 14. 数据模型测试

```bash
git commit -m "test(models): 添加数据模型测试

- 测试 PermissionStatusInfo 模型
- 测试 PermissionRequestResult 模型
- 测试 JSON 序列化和反序列化
- 测试便捷 getter 方法
- 验证数据完整性"
```

#### 15. API 测试

```bash
git commit -m "test(api): 添加 API 测试

- 测试 PermissionManager 方法
- 测试权限请求和检查
- 测试快捷方法
- 测试错误处理
- Mock permission_handler 调用"
```

### 第九阶段：性能基准测试（1 个提交）

#### 16. 性能基准测试

```bash
git commit -m "perf: 添加性能基准测试

- 添加 benchmark/permission_kit_benchmark.dart
- 测试权限状态检查性能
- 测试权限请求性能
- 测试批量操作性能
- 验证响应时间"
```

### 第十阶段：示例应用（3 个提交）

#### 17. 示例项目配置

```bash
git commit -m "docs(example): 添加示例项目配置

- 创建 example 目录
- 添加 pubspec.yaml
- 配置依赖
- 添加 analysis_options.yaml"
```

#### 18. 示例应用 UI

```bash
git commit -m "docs(example): 实现示例应用 UI

- 实现 main.dart 主界面
- 展示权限列表
- 实现权限请求功能
- 实现批量权限请求
- 添加权限状态显示
- 优化 UI 布局和样式"
```

#### 19. 示例应用平台配置

```bash
git commit -m "docs(example): 添加示例应用平台配置

- 配置 Android AndroidManifest.xml
- 配置 iOS Info.plist
- 添加权限声明
- 配置应用图标"
```

### 第十一阶段：文档（5 个提交）

#### 20. README 文档

```bash
git commit -m "docs: 添加 README 文档

- 添加 README.md 项目说明
- 项目介绍和特性说明
- 安装和快速开始指南
- 基本使用示例
- 平台配置说明
- 贡献指南链接"
```

#### 21. 快速入门指南

```bash
git commit -m "docs: 添加快速入门指南

- 添加 GETTING_STARTED.md
- 详细的安装说明
- 平台配置教程
- 基础使用教程
- 完整工作流程示例
- 最佳实践"
```

#### 22. API 参考文档

```bash
git commit -m "docs: 添加 API 参考文档

- 添加 doc/API.md
- PermissionManager 类完整文档
- PermissionDialog 类完整文档
- 所有方法的详细说明
- 数据模型参考
- 完整示例代码"
```

#### 23. 快速参考和用户指南

```bash
git commit -m "docs: 添加快速参考和用户指南

- 添加 doc/QUICK_REFERENCE.md 快速参考
- 添加 doc/USER GUIDE.md 用户指南
- API 速查表
- 常用代码片段
- 平台配置说明
- 常见问题解答"
```

#### 24. 架构和代码风格文档

```bash
git commit -m "docs: 添加架构和代码风格文档

- 添加 doc/ARCHITECTURE.md 架构设计文档
- 添加 doc/CODE_STYLE.md 代码风格指南
- 说明设计原则
- 说明模块划分
- 说明扩展指南
- 说明代码规范
- 说明最佳实践"
```

### 第十二阶段：贡献指南和变更日志（2 个提交）

#### 25. 贡献指南

```bash
git commit -m "docs: 添加贡献指南

- 添加 CONTRIBUTING.md
- 开发环境设置
- 代码规范说明
- 提交规范说明
- Pull Request 流程
- 问题报告指南"
```

#### 26. 变更日志

```bash
git commit -m "docs: 添加变更日志

- 添加 CHANGELOG.md
- 记录 v1.0.0 的所有变更
- 新增功能列表
- 核心特性说明
- 文档说明
- 依赖项说明
- 平台支持说明"
```

---

## 提交规范

### Type 类型

- `feat`: 新功能
- `fix`: Bug 修复
- `docs`: 文档变更
- `style`: 代码格式（不影响代码运行）
- `refactor`: 重构
- `perf`: 性能优化
- `test`: 测试相关
- `chore`: 构建过程或辅助工具的变动
- `ci`: CI 配置变更

### Scope 范围

- `models`: 数据模型
- `api`: Dart API 层
- `ui`: UI 组件
- `android`: Android 平台实现
- `ios`: iOS 平台实现
- `example`: 示例应用

### 提交信息格式

```text
<类型>(<范围>): <简短描述>

<详细描述>
- 变更点 1
- 变更点 2
- 变更点 3
```

---

## 执行计划

### 准备工作

1. ✅ 确保所有文件已保存
2. ✅ 确保测试通过
3. ✅ 确保代码分析通过
4. ✅ 确保项目可以正常运行

### 执行步骤

按照上述 26 个提交逐个执行，每个提交：

1. 只包含一个逻辑变更
2. 提交信息清晰明确
3. 代码可编译可运行
4. 相关测试通过

### 提交命令示例

```bash
# 添加文件
git add <files>

# 提交
git commit -m "<type>(<scope>): <description>

<body>"

# 查看提交历史
git log --oneline

# 查看提交详情
git show <commit-hash>
```

### 最终步骤

```bash
# 创建标签
git tag -a v1.0.0 -m "Release version 1.0.0"

# 推送到远程仓库
git push origin main
git push origin v1.0.0
```

---

## 提交分组建议

### 方案 A：详细提交（26 个提交）

按照上述方案逐个提交，展现完整开发过程，适合：

- 团队协作
- 代码审查
- 学习参考
- 历史追溯

### 方案 B：精简提交（约 10 个提交）

合并相关提交，适合个人项目快速发布：

```text
1. chore: 项目初始化（合并 1-5）
2. docs: 添加许可证（6）
3. feat(models): 实现数据模型（合并 7-8）
4. feat(api): 实现核心 API（合并 9-11）
5. feat(platform): 实现平台支持（合并 12-13）
6. test: 添加测试和性能测试（合并 14-16）
7. docs(example): 实现示例应用（合并 17-19）
8. docs: 添加核心文档（合并 20-22）
9. docs: 完善文档（合并 23-24）
10. docs: 添加贡献指南和变更日志（合并 25-26）
```

### 方案 C：极简提交（约 5 个提交）

最小化提交数量，适合快速原型：

```text
1. chore: 项目初始化和配置（合并 1-6）
2. feat: 实现核心功能（合并 7-13）
3. test: 添加测试（合并 14-16）
4. docs(example): 实现示例应用（合并 17-19）
5. docs: 完善文档（合并 20-26）
```

---

## 项目特点

### 核心功能

- ✅ 统一的权限管理 API
- ✅ 权限请求和状态检查
- ✅ 批量权限管理
- ✅ 内置权限对话框
- ✅ 设置页面导航
- ✅ 常用权限快捷方法
- ✅ 跨平台支持（Android、iOS、Windows、Linux、macOS）

### 技术特性

- ✅ 基于 permission_handler
- ✅ 类型安全的数据模型
- ✅ 异步非阻塞调用
- ✅ 便捷的 getter 方法
- ✅ JSON 序列化支持
- ✅ 时间戳记录

### 质量保证

- ✅ 单元测试覆盖
- ✅ 性能基准测试
- ✅ 代码分析通过
- ✅ 完整文档覆盖
- ✅ 示例应用演示
- ✅ CI/CD 自动化

### 设计理念

- 🎯 易用性：简单直观的 API
- 🔧 可扩展：易于添加新权限类型
- 📦 模块化：清晰的代码结构
- 🚀 性能：快速权限检查
- 🔒 类型安全：强类型数据模型
- 👥 用户友好：内置对话框和引导

---

## 项目结构

```text
permission_kit/
├── lib/
│   ├── permission_kit.dart              # 主导出文件
│   └── src/
│       ├── permission_manager.dart      # 核心 API
│       ├── permission_dialog.dart       # 对话框辅助类
│       └── models/                      # 数据模型
│           ├── permission_status_info.dart
│           └── permission_request_result.dart
├── android/                             # Android 平台
├── ios/                                 # iOS 平台
├── test/                                # 测试
├── example/                             # 示例应用
├── benchmark/                           # 性能测试
└── doc/                                 # 文档
    ├── API.md
    ├── ARCHITECTURE.md
    ├── CODE_STYLE.md
    ├── QUICK_REFERENCE.md
    └── USER GUIDE.md
```

---

## 版本信息

**项目名称**: permission_kit  
**版本**: v1.0.0  
**发布日期**: 2024-03-08  
**提交方案**: 详细版本（26 个提交）

---

## 当前状态

- ✅ 所有代码已完成
- ✅ Android 和 iOS 平台实现完成
- ✅ 文档已完善
- ✅ 示例应用已实现
- ✅ 所有测试通过
- ✅ 代码分析通过
- ✅ CI/CD 配置完成
- 🚀 准备执行详细提交方案（26 个提交）

---

**准备日期**: 2026-03-11  
**项目**: permission_kit  
**版本**: v1.0.0  
**状态**: 待执行 ✅
