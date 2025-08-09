import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

/// 调试辅助工具类
class DebugHelper {
  /// 打印调试信息
  static void log(String message, {String? tag}) {
    if (kDebugMode) {
      print('${tag != null ? '[$tag] ' : ''}$message');
    }
  }

  /// 打印Widget信息
  static void logWidget(String widgetName, {Map<String, dynamic>? properties}) {
    if (kDebugMode) {
      print('Widget: $widgetName');
      if (properties != null) {
        properties.forEach((key, value) {
          print('  $key: $value');
        });
      }
    }
  }

  /// 显示调试信息对话框
  static void showDebugDialog(
    BuildContext context,
    String title,
    String content,
  ) {
    if (kDebugMode) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(title),
          content: Text(content),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('确定'),
            ),
          ],
        ),
      );
    }
  }

  /// 显示调试信息SnackBar
  static void showDebugSnackBar(BuildContext context, String message) {
    if (kDebugMode) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Debug: $message'),
          backgroundColor: Colors.orange,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  /// 获取屏幕信息
  static Map<String, dynamic> getScreenInfo(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    return {
      'width': mediaQuery.size.width,
      'height': mediaQuery.size.height,
      'pixelRatio': mediaQuery.devicePixelRatio,
      'platform': Theme.of(context).platform,
    };
  }

  /// 打印屏幕信息
  static void logScreenInfo(BuildContext context) {
    if (kDebugMode) {
      final info = getScreenInfo(context);
      print('Screen Info:');
      info.forEach((key, value) {
        print('  $key: $value');
      });
    }
  }
}
