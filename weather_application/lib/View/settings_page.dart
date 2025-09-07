// lib/View/settings_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_application/Provider/language_provider.dart';
import 'package:weather_application/Provider/theme_provider.dart';
import 'package:weather_application/Utils/translations.dart';

// Settings providers
final notificationsProvider = StateProvider<bool>((ref) => true);
final weatherAlertsProvider = StateProvider<bool>((ref) => true);
final dailyForecastProvider = StateProvider<bool>((ref) => true);
final autoDetectLocationProvider = StateProvider<bool>((ref) => false);
final temperatureUnitProvider = StateProvider<String>((ref) => 'celsius');

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLanguage = ref.watch(languageProvider);
    final themeMode = ref.watch(themeNotifierProvider);
    final themeNotifier = ref.read(themeNotifierProvider.notifier);
    final isDark = themeMode == ThemeMode.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).primaryColor,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? [
                    const Color(0xFF1A1A2E),
                    const Color(0xFF16213E),
                    const Color(0xFF0F3460),
                  ]
                : [
                    const Color(0xFF87CEEB),
                    const Color(0xFF98D8E8),
                    const Color(0xFFF0F8FF),
                  ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Custom App Bar
              Container(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Colors.orange, Colors.deepOrange],
                          ),
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.orange.withOpacity(0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Text(
                      Translations.get('app_settings', currentLanguage),
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.white,
                        shadows: [
                          Shadow(
                            color: Colors.black.withOpacity(0.3),
                            offset: const Offset(2, 2),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Settings Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // General Section
                      const SizedBox(height: 15),

                      // Appearance Section
                      const SizedBox(height: 30),
                      _buildSectionHeader(
                        Translations.get('appearance', currentLanguage),
                        Icons.palette,
                        isDark,
                      ),
                      const SizedBox(height: 15),

                      _buildDropdownTile(
                        context: context,
                        icon: Icons.thermostat,
                        title: Translations.get(
                          'temperature_unit',
                          currentLanguage,
                        ),
                        subtitle:
                            ref.watch(temperatureUnitProvider) == 'celsius'
                            ? Translations.get('celsius', currentLanguage)
                            : Translations.get('fahrenheit', currentLanguage),
                        value: ref.watch(temperatureUnitProvider),
                        items: [
                          DropdownMenuItem(
                            value: 'celsius',
                            child: Text(
                              Translations.get('celsius', currentLanguage),
                            ),
                          ),
                          DropdownMenuItem(
                            value: 'fahrenheit',
                            child: Text(
                              Translations.get('fahrenheit', currentLanguage),
                            ),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            ref.read(temperatureUnitProvider.notifier).state =
                                value;
                          }
                        },
                        gradientColors: [Colors.green, Colors.teal],
                        isDark: isDark,
                      ),

                      // Notifications Section
                      const SizedBox(height: 30),
                      _buildSectionHeader(
                        Translations.get('notifications', currentLanguage),
                        Icons.notifications,
                        isDark,
                      ),
                      const SizedBox(height: 15),

                      _buildSwitchTile(
                        context: context,
                        icon: Icons.notifications_active,
                        title: Translations.get(
                          'push_notifications',
                          currentLanguage,
                        ),
                        subtitle: 'Receive weather updates',
                        value: ref.watch(notificationsProvider),
                        onChanged: (value) =>
                            ref.read(notificationsProvider.notifier).state =
                                value,
                        gradientColors: [Colors.purple, Colors.deepPurple],
                        isDark: isDark,
                      ),

                      _buildSwitchTile(
                        context: context,
                        icon: Icons.warning,
                        title: Translations.get(
                          'weather_alerts',
                          currentLanguage,
                        ),
                        subtitle: 'Severe weather warnings',
                        value: ref.watch(weatherAlertsProvider),
                        onChanged: (value) =>
                            ref.read(weatherAlertsProvider.notifier).state =
                                value,
                        gradientColors: [Colors.red, Colors.deepOrange],
                        isDark: isDark,
                      ),

                      _buildSwitchTile(
                        context: context,
                        icon: Icons.today,
                        title: Translations.get(
                          'daily_forecast',
                          currentLanguage,
                        ),
                        subtitle: 'Daily weather summary',
                        value: ref.watch(dailyForecastProvider),
                        onChanged: (value) =>
                            ref.read(dailyForecastProvider.notifier).state =
                                value,
                        gradientColors: [Colors.cyan, Colors.blue],
                        isDark: isDark,
                      ),

                      // Location Section
                      const SizedBox(height: 30),
                      _buildSectionHeader(
                        Translations.get('location', currentLanguage),
                        Icons.location_on,
                        isDark,
                      ),
                      const SizedBox(height: 15),

                      _buildSwitchTile(
                        context: context,
                        icon: Icons.my_location,
                        title: Translations.get('auto_detect', currentLanguage),
                        subtitle: 'Automatically detect your location',
                        value: ref.watch(autoDetectLocationProvider),
                        onChanged: (value) =>
                            ref
                                    .read(autoDetectLocationProvider.notifier)
                                    .state =
                                value,
                        gradientColors: [Colors.teal, Colors.green],
                        isDark: isDark,
                      ),

                      // About Section
                      const SizedBox(height: 30),
                      _buildSectionHeader(
                        Translations.get('about', currentLanguage),
                        Icons.info,
                        isDark,
                      ),
                      const SizedBox(height: 15),

                      _buildSettingsTile(
                        context: context,
                        icon: Icons.info_outline,
                        title: Translations.get('app_version', currentLanguage),
                        subtitle: '1.0.0',
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Weather App v1.0.0'),
                              backgroundColor: Colors.blue,
                            ),
                          );
                        },
                        gradientColors: [Colors.indigo, Colors.blue],
                        isDark: isDark,
                      ),

                      _buildSettingsTile(
                        context: context,
                        icon: Icons.privacy_tip,
                        title: Translations.get(
                          'privacy_policy',
                          currentLanguage,
                        ),
                        subtitle: 'View our privacy policy',
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                currentLanguage == AppLanguage.sinhala
                                    ? 'රහස්‍යතා ප්‍රතිපත්තිය ඉදිරියේදී!'
                                    : 'Privacy policy coming soon!',
                              ),
                              backgroundColor: Colors.green,
                            ),
                          );
                        },
                        gradientColors: [Colors.green, Colors.lightGreen],
                        isDark: isDark,
                      ),

                      _buildSettingsTile(
                        context: context,
                        icon: Icons.description,
                        title: Translations.get(
                          'terms_service',
                          currentLanguage,
                        ),
                        subtitle: 'Terms and conditions',
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                currentLanguage == AppLanguage.sinhala
                                    ? 'සේවා කොන්දේසි ඉදිරියේදී!'
                                    : 'Terms of service coming soon!',
                              ),
                              backgroundColor: Colors.orange,
                            ),
                          );
                        },
                        gradientColors: [Colors.orange, Colors.deepOrange],
                        isDark: isDark,
                      ),

                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon, bool isDark) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Colors.deepPurple, Colors.purple],
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 15),
        Text(
          title,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : const Color.fromARGB(255, 0, 0, 0),
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required List<Color> gradientColors,
    required bool isDark,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.grey.shade800.withOpacity(0.5)
                  : Colors.white.withOpacity(0.3),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: gradientColors[0].withOpacity(0.3),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: gradientColors[0].withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: gradientColors),
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: gradientColors[0].withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Icon(icon, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? Colors.white
                              : const Color.fromARGB(255, 0, 0, 0),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 14,
                          color:
                              (isDark
                                      ? Colors.white
                                      : const Color.fromARGB(255, 0, 0, 0))
                                  .withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: gradientColors[0],
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSwitchTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
    required List<Color> gradientColors,
    required bool isDark,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isDark
              ? Colors.grey.shade800.withOpacity(0.5)
              : Colors.white.withOpacity(0.3),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: gradientColors[0].withOpacity(0.3),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: gradientColors[0].withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: gradientColors),
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: gradientColors[0].withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: isDark
                          ? Colors.white
                          : const Color.fromARGB(255, 0, 0, 0),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color:
                          (isDark
                                  ? Colors.white
                                  : const Color.fromARGB(255, 0, 0, 0))
                              .withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
            Switch(
              value: value,
              onChanged: onChanged,
              activeColor: gradientColors[0],
              activeTrackColor: gradientColors[0].withOpacity(0.3),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdownTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required String value,
    required List<DropdownMenuItem<String>> items,
    required Function(String?) onChanged,
    required List<Color> gradientColors,
    required bool isDark,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isDark
              ? Colors.grey.shade800.withOpacity(0.5)
              : Colors.white.withOpacity(0.3),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: gradientColors[0].withOpacity(0.3),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: gradientColors[0].withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: gradientColors),
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: gradientColors[0].withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: isDark
                          ? Colors.white
                          : const Color.fromARGB(255, 0, 0, 0),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color:
                          (isDark
                                  ? Colors.white
                                  : const Color.fromARGB(255, 0, 0, 0))
                              .withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
            DropdownButton<String>(
              value: value,
              items: items,
              onChanged: onChanged,
              dropdownColor: isDark ? Colors.grey.shade800 : Colors.white,
              style: TextStyle(color: isDark ? Colors.white : Colors.black),
              underline: Container(),
              icon: Icon(Icons.arrow_drop_down, color: gradientColors[0]),
            ),
          ],
        ),
      ),
    );
  }
}
