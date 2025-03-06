import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final notificationSettingsProvider = StateNotifierProvider<NotificationSettingsNotifier, NotificationSettings>((ref) {
  return NotificationSettingsNotifier();
});

class NotificationSettings {
  final bool pushEnabled;
  final bool emailEnabled;
  final bool reminderEnabled;
  final bool weeklyDigestEnabled;

  const NotificationSettings({
    this.pushEnabled = true,
    this.emailEnabled = true,
    this.reminderEnabled = true,
    this.weeklyDigestEnabled = true,
  });

  NotificationSettings copyWith({
    bool? pushEnabled,
    bool? emailEnabled,
    bool? reminderEnabled,
    bool? weeklyDigestEnabled,
  }) {
    return NotificationSettings(
      pushEnabled: pushEnabled ?? this.pushEnabled,
      emailEnabled: emailEnabled ?? this.emailEnabled,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      weeklyDigestEnabled: weeklyDigestEnabled ?? this.weeklyDigestEnabled,
    );
  }
}

class NotificationSettingsNotifier extends StateNotifier<NotificationSettings> {
  static const _prefsKey = 'notification_settings';
  late final SharedPreferences _prefs;

  NotificationSettingsNotifier() : super(const NotificationSettings()) {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    _prefs = await SharedPreferences.getInstance();
    state = NotificationSettings(
      pushEnabled: _prefs.getBool('${_prefsKey}_push') ?? true,
      emailEnabled: _prefs.getBool('${_prefsKey}_email') ?? true,
      reminderEnabled: _prefs.getBool('${_prefsKey}_reminder') ?? true,
      weeklyDigestEnabled: _prefs.getBool('${_prefsKey}_weekly') ?? true,
    );
  }

  Future<void> _saveSettings() async {
    await _prefs.setBool('${_prefsKey}_push', state.pushEnabled);
    await _prefs.setBool('${_prefsKey}_email', state.emailEnabled);
    await _prefs.setBool('${_prefsKey}_reminder', state.reminderEnabled);
    await _prefs.setBool('${_prefsKey}_weekly', state.weeklyDigestEnabled);
  }

  void togglePushNotifications(bool value) {
    state = state.copyWith(pushEnabled: value);
    _saveSettings();
  }

  void toggleEmailNotifications(bool value) {
    state = state.copyWith(emailEnabled: value);
    _saveSettings();
  }

  void toggleReminders(bool value) {
    state = state.copyWith(reminderEnabled: value);
    _saveSettings();
  }

  void toggleWeeklyDigest(bool value) {
    state = state.copyWith(weeklyDigestEnabled: value);
    _saveSettings();
  }
}

class NotificationsSettingsScreen extends ConsumerWidget {
  const NotificationsSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(notificationSettingsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notification Settings'),
      ),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Push Notifications'),
            subtitle: const Text('Receive notifications on your device'),
            value: settings.pushEnabled,
            onChanged: (value) {
              ref.read(notificationSettingsProvider.notifier).togglePushNotifications(value);
            },
          ),
          SwitchListTile(
            title: const Text('Email Notifications'),
            subtitle: const Text('Receive updates via email'),
            value: settings.emailEnabled,
            onChanged: (value) {
              ref.read(notificationSettingsProvider.notifier).toggleEmailNotifications(value);
            },
          ),
          SwitchListTile(
            title: const Text('Story Reminders'),
            subtitle: const Text('Get reminded to create stories'),
            value: settings.reminderEnabled,
            onChanged: (value) {
              ref.read(notificationSettingsProvider.notifier).toggleReminders(value);
            },
          ),
          SwitchListTile(
            title: const Text('Weekly Digest'),
            subtitle: const Text('Receive a weekly summary of your stories'),
            value: settings.weeklyDigestEnabled,
            onChanged: (value) {
              ref.read(notificationSettingsProvider.notifier).toggleWeeklyDigest(value);
            },
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Note: You can change these settings at any time. Email notifications will be sent to the email address associated with your account.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
            ),
          ),
        ],
      ),
    );
  }
} 