import 'package:flutter/material.dart';
import 'pages/profile_page.dart';
import 'pages/settings_page.dart';

// 应用入口函数，类似于Vue的main.js
void main() {
  runApp(const MyApp());
}

// MyApp是整个应用的根组件，相当于Vue的App.vue
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      // 设置主题色，这里用绿色作为种子色
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      // 设置首页
      home: const MyHomePage(title: '我的第一个Flutter应用'),
    );
  }
}

// MyHomePage是首页组件，继承自StatefulWidget，类似于有状态的Vue组件
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// _MyHomePageState是MyHomePage的状态类，管理页面的状态
class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0; // 计数器变量

  // 点击按钮时调用，计数器加1，setState会触发页面刷新
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 顶部导航栏
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      // 页面主体内容居中显示
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('您已经点击按钮次数：'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      // 右下角的悬浮按钮，点击时计数器加1
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: '加一',
        child: const Icon(Icons.add),
      ),
      // 底部导航栏，类似于TabBar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // 支持超过3个tab
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: '首页'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: '个人'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: '设置'),
        ],
        // 点击底部导航栏的回调
        onTap: (index) {
          switch (index) {
            case 0:
              // 当前就是首页，不需要操作
              break;
            case 1:
              // 跳转到个人资料页面
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilePage()),
              );
              break;
            case 2:
              // 跳转到设置页面
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsPage()),
              );
              break;
          }
        },
      ),
    );
  }
}
