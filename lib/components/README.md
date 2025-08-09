# Flutter 组件编写指南

## 1. 组件类型

### StatelessWidget (无状态组件)
- 适用于静态内容
- 性能更好
- 不可变状态

```dart
class MyWidget extends StatelessWidget {
  final String title;
  
  const MyWidget({super.key, required this.title});
  
  @override
  Widget build(BuildContext context) {
    return Text(title);
  }
}
```

### StatefulWidget (有状态组件)
- 适用于需要状态管理的组件
- 可以响应状态变化
- 生命周期管理

```dart
class MyStatefulWidget extends StatefulWidget {
  @override
  State<MyStatefulWidget> createState() => _MyStatefulWidgetState();
}

class _MyStatefulWidgetState extends State<MyStatefulWidget> {
  int _count = 0;
  
  void _increment() {
    setState(() {
      _count++;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('$_count'),
        ElevatedButton(
          onPressed: _increment,
          child: Text('增加'),
        ),
      ],
    );
  }
}
```

## 2. 参数设计原则

### 必需参数 (required)
- 组件核心功能必需的参数
- 使用 `required` 关键字

### 可选参数
- 提供默认值
- 使用 `?` 标记可空类型
- 提供合理的默认值

### 回调函数
- 使用 `VoidCallback?` 或 `Function(T)?`
- 提供默认值 `null`

## 3. 样式设计

### 主题一致性
- 使用 `Theme.of(context)` 获取主题
- 支持深色/浅色模式

### 响应式设计
- 使用 `MediaQuery` 适配不同屏幕
- 支持不同尺寸的设备

## 4. 性能优化

### const 构造函数
- 尽可能使用 `const` 构造函数
- 减少不必要的重建

### 合理使用 setState
- 只在必要时调用 `setState`
- 避免在 build 方法中调用

## 5. 可访问性

### 语义化标签
- 使用 `Semantics` 提供语义信息
- 支持屏幕阅读器

### 键盘导航
- 支持键盘操作
- 提供焦点管理

## 6. 测试友好

### 可测试性
- 提供测试 ID
- 分离业务逻辑和 UI

### 模拟数据
- 提供测试用的模拟数据
- 支持单元测试和集成测试

## 7. 文档和注释

### 文档注释
```dart
/// 自定义按钮组件
/// 
/// 支持多种样式和图标的自定义按钮
/// 
/// 示例:
/// ```dart
/// CustomButton(
///   text: '点击我',
///   onPressed: () => print('按钮被点击'),
/// )
/// ```
class CustomButton extends StatelessWidget {
  // ...
}
```

### 代码注释
- 解释复杂的业务逻辑
- 说明重要的设计决策

## 8. 错误处理

### 参数验证
```dart
class MyWidget extends StatelessWidget {
  final int count;
  
  const MyWidget({super.key, required this.count}) 
    : assert(count >= 0, 'count must be non-negative');
  
  @override
  Widget build(BuildContext context) {
    return Text('$count');
  }
}
```

### 异常处理
- 提供合理的错误信息
- 优雅降级处理异常

## 9. 国际化支持

### 文本国际化
- 使用 `AppLocalizations`
- 支持多语言

### 数字和日期格式化
- 使用 `intl` 包
- 支持本地化格式

## 10. 组件组合

### 组合优于继承
- 使用组合模式
- 提高代码复用性

### 插槽模式
```dart
class CardWidget extends StatelessWidget {
  final Widget? header;
  final Widget? body;
  final Widget? footer;
  
  const CardWidget({
    super.key,
    this.header,
    this.body,
    this.footer,
  });
  
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          if (header != null) header!,
          if (body != null) body!,
          if (footer != null) footer!,
        ],
      ),
    );
  }
}
``` 