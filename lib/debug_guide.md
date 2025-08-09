# Flutter 前端调试工具使用指南

## 1. Flutter Inspector (最强大的调试工具)

### 启动方式
```bash
# 启动调试模式
flutter run --debug

# 在运行中的应用中按 'i' 键打开 Inspector
```

### 主要功能
- **Widget树查看器**: 实时查看Widget层级结构
- **属性检查器**: 查看和修改Widget属性
- **布局调试**: 显示布局边界和约束
- **性能分析**: 查看帧率和性能数据

### 使用技巧
1. **选择Widget**: 点击Inspector中的Widget查看其属性
2. **修改属性**: 在属性面板中实时修改Widget属性
3. **布局调试**: 开启"Show Guidelines"查看布局约束
4. **性能分析**: 使用"Performance Overlay"查看帧率

## 2. 浏览器开发者工具 (Web平台)

### 启动Web调试
```bash
# 启动Web调试模式
flutter run -d chrome --web-port=8080
```

### F12 开发者工具功能

#### Elements (元素) 标签
- **DOM结构**: 查看HTML元素层级
- **CSS样式**: 实时修改样式
- **事件监听**: 查看事件绑定
- **断点调试**: 在元素上设置断点

#### Console (控制台) 标签
- **错误日志**: 查看JavaScript错误
- **调试输出**: 查看console.log输出
- **网络错误**: 查看网络请求错误
- **执行代码**: 在控制台执行调试代码

#### Network (网络) 标签
- **API请求**: 监控所有网络请求
- **请求详情**: 查看请求头、响应数据
- **性能分析**: 分析请求耗时
- **缓存状态**: 查看缓存命中情况

#### Application (应用) 标签
- **本地存储**: 查看localStorage/sessionStorage
- **Cookie管理**: 查看和管理Cookie
- **缓存数据**: 查看应用缓存
- **Service Workers**: 管理PWA功能

#### Sources (源代码) 标签
- **断点调试**: 在JavaScript代码中设置断点
- **代码执行**: 单步执行代码
- **变量查看**: 查看变量值
- **调用栈**: 查看函数调用栈

## 3. 调试技巧

### 添加调试代码
```dart
// 使用DebugHelper进行调试
DebugHelper.log('用户点击了按钮', tag: 'USER_ACTION');
DebugHelper.logWidget('MyWidget', properties: {'count': 5});
DebugHelper.showDebugSnackBar(context, '调试信息');
```

### 性能调试
```dart
// 使用Flutter的性能工具
import 'package:flutter/rendering.dart';

// 开启性能覆盖层
debugPaintSizeEnabled = true;
debugPaintBaselinesEnabled = true;
debugPaintPointersEnabled = true;
```

### 网络调试
```dart
// 在Web平台查看网络请求
// 打开浏览器开发者工具的Network标签
// 查看所有API请求和响应
```

## 4. 常见调试场景

### 布局问题调试
1. 使用Flutter Inspector查看Widget树
2. 开启"Show Guidelines"查看布局约束
3. 在浏览器中右键检查元素
4. 使用CSS调试工具修改样式

### 状态管理调试
1. 使用DebugHelper记录状态变化
2. 在Flutter Inspector中查看State
3. 使用Redux DevTools (如果使用Redux)

### 网络请求调试
1. 在浏览器Network标签中查看请求
2. 使用console.log输出请求数据
3. 检查API响应格式

### 性能问题调试
1. 使用Flutter Inspector的性能分析
2. 查看浏览器Performance标签
3. 使用Timeline工具分析性能瓶颈

## 5. 调试最佳实践

### 代码组织
- 将调试代码放在`kDebugMode`条件中
- 使用统一的调试工具类
- 为调试信息添加标签分类

### 性能考虑
- 避免在生产环境中输出调试信息
- 使用条件编译减少调试代码
- 合理使用断点和日志

### 用户体验
- 调试信息不影响正常功能
- 提供友好的错误提示
- 支持调试模式的开关

## 6. 调试工具快捷键

### Flutter Inspector
- `i`: 打开/关闭Inspector
- `p`: 显示性能覆盖层
- `o`: 显示网格覆盖层

### 浏览器开发者工具
- `F12`: 打开开发者工具
- `Ctrl+Shift+I`: 打开开发者工具
- `Ctrl+Shift+C`: 元素选择器
- `Ctrl+Shift+J`: 打开控制台

## 7. 调试环境配置

### 开发环境
```dart
// 在main.dart中配置调试模式
void main() {
  if (kDebugMode) {
    // 开启调试功能
    debugPaintSizeEnabled = true;
  }
  runApp(MyApp());
}
```

### 生产环境
```dart
// 确保生产环境不包含调试代码
if (kDebugMode) {
  print('这是调试信息');
}
``` 