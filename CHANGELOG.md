# Changelog | 更新日志

## Table of Contents | 目录

- [English](#english)
- [中文](#中文)

---

## English

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

### [1.0.3] - 2026-03-29

#### Fixed

- Fixed Android package name from `com.example.permission_kit` to `dev.fluttercommunity.permission_kit`
- Implemented complete Android native plugin with permission checking, settings navigation, and system information
- Fixed plugin loading issues by correcting package declaration and directory structure

#### Improved

- Enhanced Android platform support with native implementations
- Added permission group information retrieval
- Added system information retrieval
- Better compatibility with FlutterCommunity package naming standards

---

### [1.0.2] - 2026-03-16

#### Fixed

- Fixed constructor ordering warnings in model classes
- Fixed constructor ordering in PermissionManager singleton
- Improved code analysis compliance

#### Improved

- Enhanced code quality and analysis compliance
- Better code organization following Dart best practices

---

### [1.0.1] - 2026-03-16

#### Improved

- Added comprehensive dartdoc comments
- Improved PermissionManager class documentation
- Improved PermissionDialog class documentation
- Improved main export file documentation
- Enhanced code readability and maintainability

---

### [1.0.0] - 2026-03-11

#### Added

- Initial release of permission_kit
- Unified permission request API
- Permission status checking
- Built-in permission dialogs
- Settings navigation
- Batch permission management
- Permission result analysis
- Quick methods for common permissions
- Cross-platform support (Android, iOS, Windows, Linux, macOS)

#### Features

- **PermissionManager**: Main permission management class
- **PermissionDialog**: Permission dialog helper class
- **PermissionStatusInfo**: Permission status information model
- **PermissionRequestResult**: Permission request result model

#### Permission Management

- Request single permission
- Request multiple permissions
- Check permission status
- Check multiple permissions status
- Open app settings
- Check permanently denied status
- Check should show rationale
- Check service enabled status

#### Quick Methods

- Camera permission
- Photos permission
- Microphone permission
- Location permission
- Location always permission
- Notification permission
- Contacts permission
- Calendar permission
- Storage permission
- Bluetooth permission

#### Dialog Helpers

- Rationale dialog
- Denied dialog
- Permanently denied dialog
- Multiple permissions dialog
- Result dialog

#### Documentation

- Comprehensive README with usage examples
- Getting started guide
- API documentation
- Example app with beautiful UI
- Chinese language support

#### Dependencies

- permission_handler: ^11.0.0 - Permission handling

---

## 中文

本项目的所有重要更改都将记录在此文件中。

格式基于 [Keep a Changelog](https://keepachangelog.com/zh-CN/1.0.0/)，
本项目遵循 [语义化版本](https://semver.org/lang/zh-CN/)。

### [1.0.3] - 2026-03-29

#### 修复

- 修复 Android 包名从 `com.example.permission_kit` 更改为 `dev.fluttercommunity.permission_kit`
- 实现完整的 Android 原生插件，包括权限检查、设置导航和系统信息获取
- 修复插件加载问题，修正包声明和目录结构

#### 改进

- 增强了 Android 平台支持的原生实现
- 添加了权限组信息检索功能
- 添加了系统信息检索功能
- 更好的兼容 FlutterCommunity 包命名规范

---

### [1.0.2] - 2026-03-16

#### 修复

- 修复模型类中的构造函数顺序警告
- 修复 PermissionManager 单例中的构造函数顺序
- 改进代码分析合规性

#### 改进

- 增强代码质量和分析合规性
- 更好地遵循 Dart 最佳实践的代码组织

---

### [1.0.1] - 2026-03-16

#### 改进

- 添加完整的 dartdoc 注释
- 改进 PermissionManager 类文档
- 改进 PermissionDialog 类文档
- 改进主导出文件文档
- 增强代码可读性和可维护性

---

### [1.0.0] - 2026-03-11

#### 新增

- permission_kit 首次发布
- 统一的权限请求 API
- 权限状态检查功能
- 内置权限对话框
- 设置页面导航
- 批量权限管理
- 权限结果分析
- 常用权限快捷方法
- 跨平台支持（Android、iOS、Windows、Linux、macOS）

#### 功能特性

- **PermissionManager**: 主要的权限管理类
- **PermissionDialog**: 权限对话框辅助类
- **PermissionStatusInfo**: 权限状态信息模型
- **PermissionRequestResult**: 权限请求结果模型

#### 权限管理

- 请求单个权限
- 请求多个权限
- 检查权限状态
- 检查多个权限状态
- 打开应用设置
- 检查永久拒绝状态
- 检查是否应显示权限说明
- 检查服务启用状态

#### 快捷方法

- 相机权限
- 相册权限
- 麦克风权限
- 位置权限
- 始终位置权限
- 通知权限
- 联系人权限
- 日历权限
- 存储权限
- 蓝牙权限

#### 对话框辅助

- 权限说明对话框
- 权限拒绝对话框
- 永久拒绝对话框
- 多权限请求对话框
- 结果展示对话框

#### 文档

- 包含使用示例的完整 README
- 快速入门指南
- API 文档
- 精美 UI 的示例应用
- 中文语言支持

#### 依赖

- permission_handler: ^11.0.0 - 权限处理核心库
