# 更新日志

本项目的所有重要更改都将记录在此文件中。

格式基于 [Keep a Changelog](https://keepachangelog.com/zh-CN/1.0.0/)，
本项目遵循 [语义化版本](https://semver.org/lang/zh-CN/)。

## [1.0.0] - 2026-03-11

### 新增

- permission_kit 首次发布
- 统一的权限请求 API
- 权限状态检查功能
- 内置权限对话框
- 设置页面导航
- 批量权限管理
- 权限结果分析
- 常用权限快捷方法
- 跨平台支持（Android、iOS、Windows、Linux、macOS）

### 功能特性

- **PermissionManager**: 主要的权限管理类
- **PermissionDialog**: 权限对话框辅助类
- **PermissionStatusInfo**: 权限状态信息模型
- **PermissionRequestResult**: 权限请求结果模型

### 权限管理

- 请求单个权限
- 请求多个权限
- 检查权限状态
- 检查多个权限状态
- 打开应用设置
- 检查永久拒绝状态
- 检查是否应显示权限说明
- 检查服务启用状态

### 快捷方法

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

### 对话框辅助

- 权限说明对话框
- 权限拒绝对话框
- 永久拒绝对话框
- 多权限请求对话框
- 结果展示对话框

### 文档

- 包含使用示例的完整 README
- 快速入门指南
- API 文档
- 精美 UI 的示例应用
- 中文语言支持

### 依赖

- permission_handler: ^11.0.0 - 权限处理核心库
