// lib/screens/settings_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/budget_provider.dart';
import '../utils/app_colors.dart';
import 'customize_strategy_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  void _showLanguageDialog(BuildContext context) {
    final provider = Provider.of<BudgetProvider>(context, listen: false);
    showDialog(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('Select Language'),
        backgroundColor: AppColors.cardDark,
        children: [
          SimpleDialogOption(
            onPressed: () {
              provider.setLanguage('English');
              Navigator.pop(context);
            },
            child: const Text('English', style: TextStyle(fontSize: 16)),
          ),
          SimpleDialogOption(
            onPressed: () {
              provider.setLanguage('Arabic');
              Navigator.pop(context);
            },
            child: const Text('العربية (Arabic)', style: TextStyle(fontSize: 16)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<BudgetProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          _buildSettingsTile(
            context,
            icon: Icons.language,
            title: 'Language',
            subtitle: provider.language,
            onTap: () => _showLanguageDialog(context),
          ),
          _buildSettingsTile(
            context,
            icon: Icons.auto_fix_high,
            title: 'Customize Strategy',
            subtitle: 'choose your strategy',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CustomizeStrategyScreen()),
              );
            },
          ),
          _buildSettingsTile(
            context,
            icon: Icons.notifications,
            title: 'Notifications',
            subtitle: 'Manage alerts and reminders',
            onTap: () {},
          ),
          _buildSettingsTile(
            context,
            icon: Icons.currency_exchange,
            title: 'Currency',
            subtitle: 'Change default currency (\$ USD)',
            onTap: () {},
          ),
          _buildSettingsTile(
            context,
            icon: Icons.lock,
            title: 'Security',
            subtitle: 'Enable biometric lock',
            onTap: () {},
          ),
          _buildSettingsTile(
            context,
            icon: Icons.cloud_upload,
            title: 'Backup & Restore',
            subtitle: 'Sync data to the cloud',
            onTap: () {},
          ),
          const SizedBox(height: 24),
          // Log Out Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
                },
                icon: const Icon(Icons.logout, color: Colors.white),
                label: const Text(
                  'Log Out',
                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF1744), // Neon Red
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildSettingsTile(BuildContext context, {required IconData icon, required String title, required String subtitle, required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title),
      subtitle: Text(subtitle, style: const TextStyle(color: AppColors.textSecondary)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.textSecondary),
      onTap: onTap,
    );
  }
}