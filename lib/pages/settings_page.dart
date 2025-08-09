import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  // 设置项状态
  bool isDarkMode = false;
  bool isNotificationEnabled = true;
  bool isLocationEnabled = false;
  double fontSize = 16.0;
  String selectedLanguage = '中文';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('设置'),
        backgroundColor: Colors.indigo.shade600,
        foregroundColor: Colors.white,
        elevation: 2,
      ),

      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // 外观设置部分
          _buildSectionHeader('外观设置'),
          _buildSwitchTile(
            icon: Icons.dark_mode,
            title: '深色模式',
            subtitle: '启用深色主题',
            value: isDarkMode,
            onChanged: (value) {
              setState(() {
                isDarkMode = value;
              });
              _showSnackBar(isDarkMode ? '已启用深色模式' : '已关闭深色模式');
            },
          ),

          _buildSliderTile(
            icon: Icons.text_fields,
            title: '字体大小',
            subtitle: '调整应用字体大小',
            value: fontSize,
            min: 12.0,
            max: 24.0,
            onChanged: (value) {
              setState(() {
                fontSize = value;
              });
            },
          ),

          const SizedBox(height: 20),

          // 通知设置部分
          _buildSectionHeader('通知设置'),
          _buildSwitchTile(
            icon: Icons.notifications,
            title: '推送通知',
            subtitle: '接收应用通知',
            value: isNotificationEnabled,
            onChanged: (value) {
              setState(() {
                isNotificationEnabled = value;
              });
              _showSnackBar(isNotificationEnabled ? '已开启通知' : '已关闭通知');
            },
          ),

          const SizedBox(height: 20),

          // 隐私设置部分
          _buildSectionHeader('隐私设置'),
          _buildSwitchTile(
            icon: Icons.location_on,
            title: '位置服务',
            subtitle: '允许应用访问位置信息',
            value: isLocationEnabled,
            onChanged: (value) {
              setState(() {
                isLocationEnabled = value;
              });
              if (value) {
                _showLocationDialog();
              }
            },
          ),

          const SizedBox(height: 20),

          // 语言设置部分
          _buildSectionHeader('语言设置'),
          _buildLanguageTile(),

          const SizedBox(height: 20),

          // 其他设置部分
          _buildSectionHeader('其他'),
          _buildActionTile(
            icon: Icons.info,
            title: '关于应用',
            subtitle: '版本信息和帮助',
            onTap: () => _showAboutDialog(),
          ),

          _buildActionTile(
            icon: Icons.bug_report,
            title: '反馈问题',
            subtitle: '报告错误或建议',
            onTap: () => _showFeedbackDialog(),
          ),

          _buildActionTile(
            icon: Icons.logout,
            title: '退出登录',
            subtitle: '登出当前账户',
            onTap: () => _showLogoutDialog(),
            textColor: Colors.red,
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  // 构建分组标题
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, top: 8.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.indigo.shade700,
        ),
      ),
    );
  }

  // 构建开关设置项
  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: SwitchListTile(
        secondary: Icon(icon, color: Colors.indigo.shade600),
        title: Text(title),
        subtitle: Text(subtitle),
        value: value,
        onChanged: onChanged,
        activeColor: Colors.indigo.shade600,
      ),
    );
  }

  // 构建滑块设置项
  Widget _buildSliderTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required double value,
    required double min,
    required double max,
    required ValueChanged<double> onChanged,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: Colors.indigo.shade600),
        title: Text(title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(subtitle),
            Slider(
              value: value,
              min: min,
              max: max,
              divisions: (max - min).round(),
              label: value.round().toString(),
              onChanged: onChanged,
              activeColor: Colors.indigo.shade600,
            ),
          ],
        ),
      ),
    );
  }

  // 构建语言选择项
  Widget _buildLanguageTile() {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(Icons.language, color: Colors.indigo.shade600),
        title: const Text('语言'),
        subtitle: Text('当前: $selectedLanguage'),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () => _showLanguageSelector(),
      ),
    );
  }

  // 构建动作设置项
  Widget _buildActionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Color? textColor,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(icon, color: textColor ?? Colors.indigo.shade600),
        title: Text(title, style: TextStyle(color: textColor)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }

  // 显示语言选择器
  void _showLanguageSelector() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('选择语言'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('中文'),
              value: '中文',
              groupValue: selectedLanguage,
              onChanged: (value) {
                setState(() {
                  selectedLanguage = value!;
                });
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: const Text('English'),
              value: 'English',
              groupValue: selectedLanguage,
              onChanged: (value) {
                setState(() {
                  selectedLanguage = value!;
                });
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: const Text('日本語'),
              value: '日本語',
              groupValue: selectedLanguage,
              onChanged: (value) {
                setState(() {
                  selectedLanguage = value!;
                });
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  // 显示位置权限对话框
  void _showLocationDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('位置权限'),
        content: const Text('应用需要访问您的位置信息来提供基于位置的服务。'),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                isLocationEnabled = false;
              });
              Navigator.pop(context);
            },
            child: const Text('拒绝'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSnackBar('位置权限已授权');
            },
            child: const Text('允许'),
          ),
        ],
      ),
    );
  }

  // 显示关于对话框
  void _showAboutDialog() {
    showAboutDialog(
      context: context,
      applicationName: '我的第一个Flutter应用',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(Icons.flutter_dash, size: 48),
      children: [
        const Text('这是一个使用Flutter开发的示例应用。'),
        const SizedBox(height: 16),
        const Text('感谢您的使用！'),
      ],
    );
  }

  // 显示反馈对话框
  void _showFeedbackDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('反馈问题'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: '问题描述',
                hintText: '请描述您遇到的问题...',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('取消'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSnackBar('反馈已提交，感谢您的建议！');
            },
            child: const Text('提交'),
          ),
        ],
      ),
    );
  }

  // 显示退出登录确认
  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('确认退出'),
        content: const Text('您确定要退出登录吗？'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('取消'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSnackBar('已退出登录');
              // 这里可以添加实际的登出逻辑
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('确认退出'),
          ),
        ],
      ),
    );
  }

  // 显示提示消息
  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
