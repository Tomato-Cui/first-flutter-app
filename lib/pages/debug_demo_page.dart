import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import '../debug_helper.dart';

class DebugDemoPage extends StatefulWidget {
  const DebugDemoPage({super.key});

  @override
  State<DebugDemoPage> createState() => _DebugDemoPageState();
}

class _DebugDemoPageState extends State<DebugDemoPage> {
  int _counter = 0;
  String _debugInfo = '';

  @override
  void initState() {
    super.initState();
    DebugHelper.log('DebugDemoPage initialized', tag: 'LIFECYCLE');
  }

  @override
  Widget build(BuildContext context) {
    // 记录Widget构建
    DebugHelper.logWidget(
      'DebugDemoPage',
      properties: {'counter': _counter, 'timestamp': DateTime.now().toString()},
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('调试演示'),
        backgroundColor: Colors.orange.shade600,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.bug_report),
            onPressed: _showDebugInfo,
            tooltip: '显示调试信息',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 调试信息显示区域
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '调试信息',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _debugInfo.isEmpty ? '点击按钮查看调试信息' : _debugInfo,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 计数器演示
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Text(
                      '计数器: $_counter',
                      style: const TextStyle(fontSize: 24),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(
                          onPressed: _increment,
                          child: const Text('增加'),
                        ),
                        ElevatedButton(
                          onPressed: _decrement,
                          child: const Text('减少'),
                        ),
                        ElevatedButton(
                          onPressed: _reset,
                          child: const Text('重置'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 调试操作按钮
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '调试操作',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        ElevatedButton.icon(
                          onPressed: _logScreenInfo,
                          icon: const Icon(Icons.screen_share),
                          label: const Text('屏幕信息'),
                        ),
                        ElevatedButton.icon(
                          onPressed: _showDebugSnackBar,
                          icon: const Icon(Icons.message),
                          label: const Text('调试消息'),
                        ),
                        ElevatedButton.icon(
                          onPressed: _showDebugDialog,
                          icon: const Icon(Icons.info),
                          label: const Text('调试对话框'),
                        ),
                        ElevatedButton.icon(
                          onPressed: _simulateError,
                          icon: const Icon(Icons.error),
                          label: const Text('模拟错误'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _increment() {
    setState(() {
      _counter++;
    });
    DebugHelper.log('Counter incremented to $_counter', tag: 'COUNTER');
  }

  void _decrement() {
    setState(() {
      if (_counter > 0) {
        _counter--;
      }
    });
    DebugHelper.log('Counter decremented to $_counter', tag: 'COUNTER');
  }

  void _reset() {
    setState(() {
      _counter = 0;
    });
    DebugHelper.log('Counter reset to 0', tag: 'COUNTER');
  }

  void _logScreenInfo() {
    final info = DebugHelper.getScreenInfo(context);
    setState(() {
      _debugInfo = '屏幕信息:\n';
      info.forEach((key, value) {
        _debugInfo += '$key: $value\n';
      });
    });
    DebugHelper.log('Screen info logged', tag: 'DEBUG');
  }

  void _showDebugSnackBar() {
    DebugHelper.showDebugSnackBar(
      context,
      '这是一个调试消息 - ${DateTime.now().toString()}',
    );
    DebugHelper.log('Debug SnackBar shown', tag: 'DEBUG');
  }

  void _showDebugDialog() {
    DebugHelper.showDebugDialog(
      context,
      '调试对话框',
      '这是一个调试对话框，用于显示调试信息。\n\n当前计数器值: $_counter\n时间: ${DateTime.now().toString()}',
    );
    DebugHelper.log('Debug dialog shown', tag: 'DEBUG');
  }

  void _simulateError() {
    try {
      // 模拟一个错误
      throw Exception('这是一个模拟的错误');
    } catch (e) {
      DebugHelper.log('Error simulated: $e', tag: 'ERROR');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('模拟错误: $e'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  void _showDebugInfo() {
    final info =
        '''
调试信息面板
============
计数器值: $_counter
页面名称: DebugDemoPage
构建时间: ${DateTime.now().toString()}
调试模式: ${kDebugMode ? '开启' : '关闭'}
    ''';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('调试信息'),
        content: SingleChildScrollView(
          child: Text(info, style: const TextStyle(fontFamily: 'monospace')),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('关闭'),
          ),
        ],
      ),
    );
  }
}
