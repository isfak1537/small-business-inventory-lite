import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';

// SettingsScreen manages simple app settings.
// Crucially, it manages our extra-credit feature: the Theme toggle.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // We access the theme provider
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings & About'),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          // Theme Toggle Section
          SwitchListTile(
            title: const Text('Dark Mode'),
            subtitle: const Text('Toggle between Light and Dark theme'),
            value: themeProvider.isDarkMode,
            onChanged: (value) {
              final provider = context.read<ThemeProvider>();
              provider.toggleTheme(value);
            },
            secondary: Icon(
              themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
            ),
          ),
          const Divider(),
          // About Section
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('About App'),
            subtitle: Text(
              'Small Business Inventory Lite\nCreated for Mobile Application Design Lab.\nby Mohsin , Isfak,Nabil, Zarin,Ruman\n\n'
              'Features Provider for robust state management and Hive for '
              'a fast, localized NoSQL database. Designed with purely Material 3 principles.',
            ),
          )
        ],
      ),
    );
  }
}
