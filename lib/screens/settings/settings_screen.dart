import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/providers.dart';
import '../../utils/utils.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        elevation: 0,
      ),
      body: Consumer<SettingsProvider>(
        builder: (context, settingsProvider, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Appearance Section
                _SectionHeader(title: 'Appearance'),
                const SizedBox(height: 12),
                SwitchListTile(
                  title: const Text('Dark Mode'),
                  subtitle: const Text('Enable dark theme'),
                  value: settingsProvider.isDarkMode,
                  onChanged: (_) => settingsProvider.toggleDarkMode(),
                ),
                const Divider(),
                const SizedBox(height: 12),
                // Notifications Section
                _SectionHeader(title: 'Notifications'),
                const SizedBox(height: 12),
                SwitchListTile(
                  title: const Text('Enable Notifications'),
                  subtitle: const Text('Get workout reminders and updates'),
                  value: settingsProvider.notificationsEnabled,
                  onChanged: (_) => settingsProvider.toggleNotifications(),
                ),
                const Divider(),
                const SizedBox(height: 12),
                // Units Section
                _SectionHeader(title: 'Units & Preferences'),
                const SizedBox(height: 12),
                ListTile(
                  title: const Text('Weight Unit'),
                  subtitle: Text(settingsProvider.unitPreference == 'kg' ? 'Kilograms' : 'Pounds'),
                  trailing: DropdownButton<String>(
                    value: settingsProvider.unitPreference,
                    items: const [
                      DropdownMenuItem(value: 'kg', child: Text('kg')),
                      DropdownMenuItem(value: 'lbs', child: Text('lbs')),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        settingsProvider.setUnitPreference(value);
                      }
                    },
                  ),
                ),
                const Divider(),
                const SizedBox(height: 32),
                // Data Management Section
                _SectionHeader(title: 'Data Management'),
                const SizedBox(height: 12),
                ListTile(
                  title: const Text('Clear All Data'),
                  subtitle: const Text('This will delete all your workouts and preferences'),
                  trailing: const Icon(Icons.delete_outline, color: Colors.red),
                  onTap: () => _showClearDataDialog(context, settingsProvider),
                ),
                const SizedBox(height: 32),
                // App Info Section
                _SectionHeader(title: 'About'),
                const SizedBox(height: 12),
                ListTile(
                  title: const Text('App Version'),
                  subtitle: Text(AppConstants.appVersion),
                ),
                const Divider(),
                ListTile(
                  title: const Text('About FitTrack Pro'),
                  subtitle: const Text('Personal Fitness & Workout Tracker'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showClearDataDialog(BuildContext context, SettingsProvider settingsProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Data?'),
        content: const Text(
          'This action will permanently delete all your workouts and preferences. This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              settingsProvider.clearAllData();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('All data cleared')),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
    );
  }
}
