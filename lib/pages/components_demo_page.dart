import 'package:flutter/material.dart';
import '../components/custom_button.dart';
import '../components/counter_widget.dart';
import '../components/user_card.dart';
import '../components/settings_list.dart';

class ComponentsDemoPage extends StatefulWidget {
  const ComponentsDemoPage({super.key});

  @override
  State<ComponentsDemoPage> createState() => _ComponentsDemoPageState();
}

class _ComponentsDemoPageState extends State<ComponentsDemoPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('组件演示'),
        backgroundColor: Colors.purple.shade600,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 自定义按钮组件
            _buildSectionTitle('自定义按钮'),
            const SizedBox(height: 12),
            CustomButton(
              text: '主要按钮',
              onPressed: () => _showMessage('点击了主要按钮'),
              icon: Icons.check,
            ),
            const SizedBox(height: 8),
            CustomButton(
              text: '次要按钮',
              backgroundColor: Colors.grey.shade300,
              textColor: Colors.black87,
              onPressed: () => _showMessage('点击了次要按钮'),
            ),
            const SizedBox(height: 8),
            CustomButton(
              text: '危险按钮',
              backgroundColor: Colors.red.shade600,
              onPressed: () => _showMessage('点击了危险按钮'),
              icon: Icons.warning,
            ),

            const SizedBox(height: 32),

            // 计数器组件
            _buildSectionTitle('计数器组件'),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: CounterWidget(title: '基础计数器', initialValue: 0)),
                const SizedBox(width: 16),
                Expanded(
                  child: CounterWidget(
                    title: '彩色计数器',
                    initialValue: 10,
                    color: Colors.purple,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // 用户卡片组件
            _buildSectionTitle('用户卡片'),
            const SizedBox(height: 12),
            UserCard(
              name: '张三',
              email: 'zhangsan@example.com',
              isVip: true,
              onTap: () => _showMessage('点击了用户卡片'),
              onEdit: () => _showMessage('编辑用户信息'),
            ),
            const SizedBox(height: 12),
            UserCard(
              name: '李四',
              email: 'lisi@example.com',
              isVip: false,
              onTap: () => _showMessage('点击了用户卡片'),
              onEdit: () => _showMessage('编辑用户信息'),
            ),

            const SizedBox(height: 32),

            // 设置列表组件
            _buildSectionTitle('设置列表'),
            const SizedBox(height: 12),
            SettingsList(
              items: [
                SettingsItem(
                  icon: Icons.notifications,
                  title: '通知设置',
                  subtitle: '管理应用通知',
                  onTap: () => _showMessage('点击了通知设置'),
                ),
                SettingsItem(
                  icon: Icons.privacy_tip,
                  title: '隐私设置',
                  subtitle: '管理隐私选项',
                  onTap: () => _showMessage('点击了隐私设置'),
                ),
                SettingsItem(
                  icon: Icons.language,
                  title: '语言设置',
                  subtitle: '选择应用语言',
                  onTap: () => _showMessage('点击了语言设置'),
                ),
                SettingsItem(
                  icon: Icons.logout,
                  title: '退出登录',
                  subtitle: '安全退出当前账户',
                  textColor: Colors.red,
                  iconColor: Colors.red,
                  onTap: () => _showMessage('点击了退出登录'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.purple,
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
