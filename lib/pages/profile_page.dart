import 'package:flutter/material.dart';
import 'settings_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String userName = "张三";
  String userEmail = "zhangsan@example.com";
  int userAge = 25;
  bool isVip = false;

  // 用户爱好列表
  List<String> hobbies = ["编程", "阅读", "游泳", "旅游"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 应用栏
      appBar: AppBar(
        title: const Text('个人资料'),
        backgroundColor: Colors.blue.shade600,
        foregroundColor: Colors.white,
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // 导航到设置页面
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsPage()),
              );
            },
          ),
        ],
      ),

      // 主体内容
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 用户头像和基本信息卡片
            _buildProfileCard(),

            const SizedBox(height: 20),

            // 统计信息
            _buildStatsRow(),

            const SizedBox(height: 20),

            // 爱好标签
            _buildHobbiesSection(),

            const SizedBox(height: 20),

            // 操作按钮
            _buildActionButtons(),
          ],
        ),
      ),

      // 底部导航
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 1, // 当前在个人页面
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: '首页'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: '个人'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: '设置'),
        ],
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pop(context); // 返回首页
              break;
            case 1:
              // 当前页面，不需要操作
              break;
            case 2:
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

  // 构建个人资料卡片
  Widget _buildProfileCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          children: [
            // 头像
            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.blue.shade100,
              child: Text(
                userName[0], // 显示姓名首字母
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade800,
                ),
              ),
            ),

            const SizedBox(width: 20),

            // 用户信息
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    userName,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    userEmail,
                    style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '年龄: $userAge岁',
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
                  ),
                  const SizedBox(height: 8),
                  // VIP状态标签
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: isVip ? Colors.amber : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      isVip ? 'VIP会员' : '普通用户',
                      style: TextStyle(
                        fontSize: 12,
                        color: isVip ? Colors.white : Colors.grey.shade700,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 构建统计信息行
  Widget _buildStatsRow() {
    return Row(
      children: [
        Expanded(child: _buildStatCard('关注', '123', Icons.favorite)),
        const SizedBox(width: 10),
        Expanded(child: _buildStatCard('粉丝', '456', Icons.people)),
        const SizedBox(width: 10),
        Expanded(child: _buildStatCard('动态', '789', Icons.article)),
      ],
    );
  }

  // 构建单个统计卡片
  Widget _buildStatCard(String title, String count, IconData icon) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Icon(icon, color: Colors.blue.shade600, size: 24),
            const SizedBox(height: 8),
            Text(
              count,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              title,
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }

  // 构建爱好标签部分
  Widget _buildHobbiesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '兴趣爱好',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: hobbies.map((hobby) => _buildHobbyChip(hobby)).toList(),
        ),
      ],
    );
  }

  // 构建爱好标签
  Widget _buildHobbyChip(String hobby) {
    return Chip(
      label: Text(hobby),
      backgroundColor: Colors.blue.shade50,
      side: BorderSide(color: Colors.blue.shade200),
      onDeleted: () {
        setState(() {
          hobbies.remove(hobby);
        });
      },
    );
  }

  // 构建操作按钮
  Widget _buildActionButtons() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _editProfile,
            icon: const Icon(Icons.edit),
            label: const Text('编辑资料'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade600,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: _toggleVipStatus,
            icon: Icon(isVip ? Icons.star : Icons.star_border),
            label: Text(isVip ? '取消VIP' : '升级VIP'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // 编辑资料方法
  void _editProfile() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('编辑资料'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: const InputDecoration(labelText: '姓名'),
              controller: TextEditingController(text: userName),
              onChanged: (value) => userName = value,
            ),
            TextField(
              decoration: const InputDecoration(labelText: '邮箱'),
              controller: TextEditingController(text: userEmail),
              onChanged: (value) => userEmail = value,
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
              setState(() {}); // 更新UI
              Navigator.pop(context);
            },
            child: const Text('保存'),
          ),
        ],
      ),
    );
  }

  // 切换VIP状态
  void _toggleVipStatus() {
    setState(() {
      isVip = !isVip;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(isVip ? '恭喜升级为VIP会员！' : '已取消VIP会员'),
        backgroundColor: isVip ? Colors.green : Colors.orange,
      ),
    );
  }
}
