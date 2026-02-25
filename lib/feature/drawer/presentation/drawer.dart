import 'package:flutter/material.dart';
class AppDrawer extends StatelessWidget {
  final bool isDarkMode;
  final Function(bool) onThemeChanged;

  const AppDrawer({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              color: Colors.deepOrange,
              borderRadius: BorderRadius.circular(10),
            ),
            currentAccountPicture: CircleAvatar(
              backgroundImage: AssetImage(
                'assets/images/avatar.jpg',
              ),
            ),
            accountName: const Text('GEEKS FLTUTER 1'),
            accountEmail: const Text('salievyt@gmail.com'),
          ),
          Expanded(
            child: ListView(
              children: [
                ListTile(
                  trailing: Switch(
                    value: isDarkMode,
                    onChanged: onThemeChanged,
                  ),
                  leading: Icon(
                    isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  ),
                  title: const Text('Тема'),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
