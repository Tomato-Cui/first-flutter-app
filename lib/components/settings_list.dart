import 'package:flutter/material.dart';

class SettingsItem {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final Widget? trailing;
  final Color? iconColor;
  final Color? textColor;

  const SettingsItem({
    required this.icon,
    required this.title,
    this.subtitle,
    this.onTap,
    this.trailing,
    this.iconColor,
    this.textColor,
  });
}

class SettingsList extends StatelessWidget {
  final List<SettingsItem> items;
  final EdgeInsetsGeometry? padding;

  const SettingsList({super.key, required this.items, this.padding});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: padding ?? const EdgeInsets.all(16.0),
      itemCount: items.length,
      separatorBuilder: (context, index) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final item = items[index];
        return Card(
          child: ListTile(
            leading: Icon(
              item.icon,
              color: item.iconColor ?? Colors.indigo.shade600,
            ),
            title: Text(item.title, style: TextStyle(color: item.textColor)),
            subtitle: item.subtitle != null ? Text(item.subtitle!) : null,
            trailing: item.trailing ?? const Icon(Icons.arrow_forward_ios),
            onTap: item.onTap,
          ),
        );
      },
    );
  }
}
