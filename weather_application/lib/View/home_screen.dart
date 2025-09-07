import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:weather_application/Provider/theme_provider.dart';
import 'package:weather_application/Provider/language_provider.dart';
import 'package:weather_application/Utils/translations.dart';
import 'package:weather_application/Service/api_service.dart';
import 'package:weather_application/View/weekly_forecast.dart';
import 'package:weather_application/View/three_month_forecast.dart';
import 'package:weather_application/View/educational_content_page.dart';
import 'package:weather_application/View/crop_recommendation_page.dart';
import 'package:weather_application/View/language_selection_page.dart';
import 'package:weather_application/View/settings_page.dart';
import 'package:weather_application/View/contact_page.dart';

class WeatherAppHomeScreen extends ConsumerStatefulWidget {
  const WeatherAppHomeScreen({
    super.key,
    required currentWeather,
    required String city,
  });

  @override
  ConsumerState<WeatherAppHomeScreen> createState() =>
      _WeatherAppHomeScreenState();
}

class _WeatherAppHomeScreenState extends ConsumerState<WeatherAppHomeScreen> {
  final _weatherService = WeatherApiService();
  String city = "Colombo";
  String country = '';
  Map<String, dynamic> currentValue = {};
  List<dynamic> hourly = [];
  List<dynamic> pastWeek = [];
  List<dynamic> next7days = [];
  bool isLoading = false;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }

  Future<void> _fetchWeather() async {
    setState(() {
      isLoading = true;
    });
    try {
      final forecast = await _weatherService.getHourlyForecast(city);
      final past = await _weatherService.getPastSevenDaysWeather(city);

      setState(() {
        currentValue = forecast['current'] ?? {};
        hourly = forecast['forecast']['forecastday']?[0]?['hour'] ?? [];
        next7days = forecast['forecast']?['forecastday'] ?? [];
        pastWeek = past;
        city = forecast['location']?['name'] ?? city;
        country = forecast['location']?['country'] ?? '';
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        currentValue = {};
        hourly = [];
        pastWeek = [];
        next7days = [];
        isLoading = false;
      });

      if (mounted) {
        final currentLanguage = ref.read(languageProvider);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(Translations.get('city_not_found', currentLanguage)),
          ),
        );
      }
    }
  }

  String formatTime(String timeString) {
    DateTime time = DateTime.parse(timeString);
    return DateFormat.j().format(time);
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
        // Home - already here, do nothing
        break;
      case 1:
        // 3-Month Forecast
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ThreeMonthForecast()),
        ).then((_) => setState(() => _selectedIndex = 0));
        break;
      case 2:
        // Crop Recommendation Page
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const CropRecommendationPage(),
          ),
        ).then((_) => setState(() => _selectedIndex = 0));
        break;
      case 3:
        // Educational Content Page
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const EducationalContentPage(),
          ),
        ).then((_) => setState(() => _selectedIndex = 0));
        break;
      case 4:
        // Contact Page
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ContactPage()),
        ).then((_) => setState(() => _selectedIndex = 0));
        break;
    }
  }

  void _showMenuOptions() {
    final currentLanguage = ref.read(languageProvider);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? [Colors.grey.shade800, Colors.grey.shade900]
                  : [Colors.white, Colors.grey.shade50],
            ),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              // Handle bar
              Container(
                width: 50,
                height: 5,
                margin: const EdgeInsets.only(bottom: 25),
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(2.5),
                ),
              ),

              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Colors.deepPurple,
                          Color.fromARGB(255, 125, 121, 126),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Icon(
                      Icons.menu,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Text(
                    Translations.get('menu_options', currentLanguage),
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Menu Options
              _buildMenuOption(
                context,
                Icons.person_rounded,
                Translations.get('profile', currentLanguage),
                Translations.get('manage_account', currentLanguage),
                [Colors.blue, Colors.lightBlue],
                () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        Translations.get(
                          'profile_coming_soon',
                          currentLanguage,
                        ),
                      ),
                      backgroundColor: Colors.blue,
                    ),
                  );
                },
              ),

              _buildMenuOption(
                context,
                Icons.language_rounded,
                Translations.get('language', currentLanguage),
                Translations.get('choose_language', currentLanguage),
                [Colors.green, Colors.teal],
                () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LanguageSelectionPage(),
                    ),
                  );
                },
              ),

              _buildMenuOption(
                context,
                Icons.settings_rounded,
                Translations.get('settings', currentLanguage),
                Translations.get('app_preferences', currentLanguage),
                [Colors.orange, Colors.deepOrange],
                () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SettingsPage(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMenuOption(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    List<Color> gradientColors,
    VoidCallback onTap,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
                  : Colors.white.withOpacity(0.8),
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
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 14,
                          color: (isDark ? Colors.white : Colors.black87)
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

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeNotifierProvider);
    final notifier = ref.read(themeNotifierProvider.notifier);
    final currentLanguage = ref.watch(languageProvider);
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
          image: DecorationImage(
            image: NetworkImage(
              isDark
                  ? "https://images.unsplash.com/photo-1504608524841-42fe6f032b4b?w=800&q=80"
                  : "https://images.unsplash.com/photo-1534088568595-a066f410bcda?w=800&q=80",
            ),
            fit: BoxFit.cover,
            opacity: isDark ? 0.3 : 0.4,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Custom AppBar
              _buildCustomAppBar(context, isDark, notifier, currentLanguage),
              // Weather Content
              Expanded(
                child: isLoading
                    ? const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      )
                    : currentValue.isEmpty
                    ? Center(
                        child: Text(
                          Translations.get(
                            'no_data_available',
                            currentLanguage,
                          ),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                          ),
                        ),
                      )
                    : _buildWeatherContent(context, currentLanguage),
              ),
            ],
          ),
        ),
      ),

      // Updated Bottom Navigation Bar with Contact
      bottomNavigationBar: Container(
        height: 85,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Theme.of(context).cardColor,
              Theme.of(context).cardColor.withOpacity(0.9),
            ],
          ),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 25,
              offset: const Offset(0, -8),
            ),
            BoxShadow(
              color: Colors.blue.withOpacity(0.1),
              blurRadius: 15,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.transparent,
            elevation: 0,
            selectedItemColor: Colors.transparent,
            unselectedItemColor: Colors.transparent,
            selectedFontSize: 11,
            unselectedFontSize: 10,
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w700),
            unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
            items: [
              BottomNavigationBarItem(
                icon: _buildNavIcon(
                  icon: Icons.home_rounded,
                  label: Translations.get('home', currentLanguage),
                  index: 0,
                  gradientColors: [Colors.blue, Colors.blueAccent],
                  shadowColor: Colors.blue,
                ),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: _buildNavIcon(
                  icon: Icons.calendar_month_rounded,
                  label: Translations.get(
                    '3-month Forecasting',
                    currentLanguage,
                  ),
                  index: 1,
                  gradientColors: [Colors.green, Colors.teal],
                  shadowColor: Colors.green,
                ),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: _buildNavIcon(
                  icon: Icons.agriculture_rounded,
                  label: Translations.get(
                    'Crop Recommendation',
                    currentLanguage,
                  ),
                  index: 2,
                  gradientColors: [Colors.orange, Colors.deepOrange],
                  shadowColor: Colors.orange,
                ),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: _buildNavIcon(
                  icon: Icons.school_rounded,
                  label: Translations.get(
                    'Educational Content',
                    currentLanguage,
                  ),
                  index: 3,
                  gradientColors: [Colors.purple, Colors.deepPurple],
                  shadowColor: Colors.purple,
                ),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: _buildNavIcon(
                  icon: Icons.contact_mail_rounded,
                  label: Translations.get('Contact Details', currentLanguage),
                  index: 4,
                  gradientColors: [Colors.teal, Colors.cyan],
                  shadowColor: Colors.teal,
                ),
                label: '',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCustomAppBar(
    BuildContext context,
    bool isDark,
    dynamic notifier,
    AppLanguage currentLanguage,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          const SizedBox(width: 5),
          Expanded(
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: isDark ? Colors.black26 : Colors.white24,
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  color: isDark ? Colors.white24 : Colors.black12,
                  width: 1,
                ),
              ),
              child: TextField(
                style: TextStyle(color: isDark ? Colors.white : Colors.black87),
                onSubmitted: (value) {
                  if (value.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          Translations.get('enter_city_name', currentLanguage),
                        ),
                      ),
                    );
                    return;
                  }
                  city = value.trim();
                  _fetchWeather();
                },
                decoration: InputDecoration(
                  filled: false,
                  labelText: Translations.get('search_city', currentLanguage),
                  prefixIcon: Icon(
                    Icons.search,
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                  labelStyle: TextStyle(
                    color: isDark ? Colors.white70 : Colors.black54,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 15,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 15),
          // Theme Toggle Button
          GestureDetector(
            onTap: notifier.toggleTheme,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isDark
                      ? [Colors.orange, Colors.amber]
                      : [Colors.indigo, Colors.purple],
                ),
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: (isDark ? Colors.orange : Colors.indigo).withOpacity(
                      0.3,
                    ),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                isDark ? Icons.light_mode : Icons.dark_mode,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Menu Button
          GestureDetector(
            onTap: _showMenuOptions,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.deepPurple, Colors.purple],
                ),
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.purple.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(Icons.menu, color: Colors.white, size: 24),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavIcon({
    required IconData icon,
    required String label,
    required int index,
    required List<Color> gradientColors,
    required Color shadowColor,
  }) {
    final isSelected = _selectedIndex == index;
    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          padding: EdgeInsets.all(isSelected ? 12 : 8),
          decoration: BoxDecoration(
            gradient: isSelected
                ? LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: gradientColors,
                  )
                : null,
            color: isSelected ? null : Colors.transparent,
            borderRadius: BorderRadius.circular(18),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: shadowColor.withOpacity(0.4),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                    BoxShadow(
                      color: shadowColor.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Icon(
            icon,
            size: isSelected ? 28 : 24,
            color: isSelected
                ? Colors.white
                : Theme.of(context).colorScheme.secondary.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 4),
        AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 300),
          style: TextStyle(
            fontSize: isSelected ? 11 : 10,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected
                ? gradientColors[0]
                : Theme.of(context).colorScheme.secondary.withOpacity(0.7),
          ),
          child: Text(label),
        ),
      ],
    );
  }

  Widget _buildWeatherInfoCard(
    BuildContext context,
    AppLanguage currentLanguage,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: Theme.of(context).primaryColor,
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).colorScheme.primary,
              offset: const Offset(1, 1),
              blurRadius: 10,
              spreadRadius: 1,
            ),
          ],
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _infoItem(
              iconUrl:
                  "https://cdn-icons-png.flaticon.com/512/9342/9342300.png",
              label: Translations.get('humidity', currentLanguage),
              value: "${currentValue['humidity']}%",
            ),
            _infoItem(
              iconUrl:
                  "https://cdn-icons-png.flaticon.com/512/4238/4238288.png",
              label: Translations.get('wind', currentLanguage),
              value: "${currentValue['wind_kph']} kph",
            ),
            _infoItem(
              iconUrl:
                  "https://cdn-icons-png.flaticon.com/512/2387/2387908.png",
              label: Translations.get('max_temp', currentLanguage),
              value: hourly.isNotEmpty
                  ? "${hourly.map((h) => h['temp_c']).reduce((a, b) => a > b ? a : b)}°C"
                  : "N/A",
            ),
            _infoItem(
              iconUrl: "https://cdn-icons-png.flaticon.com/512/704/704730.png",
              label: Translations.get('precipitation', currentLanguage),
              value: "${currentValue['precip_mm']} mm",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeatherContent(
    BuildContext context,
    AppLanguage currentLanguage,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 10),

          // Enhanced City Display
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [Colors.black26, Colors.black12]
                    : [Colors.white30, Colors.white10],
              ),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: isDark ? Colors.white24 : Colors.black12,
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.location_on,
                  color: isDark ? Colors.white70 : Colors.black54,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  "$city${country.isNotEmpty ? ', $country' : ''}",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    color: isDark ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          // Enhanced Temperature Display
          Container(
            margin: const EdgeInsets.symmetric(vertical: 10),
            child: Column(
              children: [
                Text(
                  "${currentValue['temp_c']}°",
                  style: TextStyle(
                    fontSize: 55,
                    color: isDark ? Colors.white : Colors.white,
                    fontWeight: FontWeight.w300,
                    shadows: [
                      Shadow(
                        color: Colors.black.withOpacity(0.3),
                        offset: const Offset(2, 2),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                ),
                Text(
                  "${Translations.get('feels_like', currentLanguage)} ${currentValue['feelslike_c']}°C",
                  style: TextStyle(
                    fontSize: 16,
                    color: (isDark ? Colors.white : Colors.white).withOpacity(
                      0.9,
                    ),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // Enhanced Weather Condition
          Container(
            margin: const EdgeInsets.symmetric(vertical: 10),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [Colors.black26, Colors.black12]
                    : [Colors.white24, Colors.white12],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              currentValue['condition']?['text'] ??
                  Translations.get('no_data', currentLanguage),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                color: isDark ? Colors.white : Colors.white,
                fontWeight: FontWeight.w600,
                shadows: [
                  Shadow(
                    color: Colors.black.withOpacity(0.3),
                    offset: const Offset(1, 1),
                    blurRadius: 2,
                  ),
                ],
              ),
            ),
          ),

          // Weather Icon
          if (currentValue['condition']?['icon'] != null)
            Container(
              margin: const EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.network(
                  "https:${currentValue['condition']['icon']}",
                  height: 200,
                  width: 250,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 200,
                      width: 250,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.blue.withOpacity(0.3),
                            Colors.purple.withOpacity(0.3),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Icon(
                        Icons.cloud,
                        size: 150,
                        color: Colors.white70,
                      ),
                    );
                  },
                ),
              ),
            ),

          const SizedBox(height: 20),
          _buildWeatherInfoCard(context, currentLanguage),
          const SizedBox(height: 20),
          _buildForecastList(context, currentLanguage),
        ],
      ),
    );
  }

  Widget _infoItem({
    required String iconUrl,
    required String label,
    required String value,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.network(iconUrl, width: 30, height: 30),
        Text(
          value,
          style: TextStyle(
            color: Theme.of(context).colorScheme.secondary,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(color: Theme.of(context).colorScheme.secondary),
        ),
      ],
    );
  }

  Widget _buildForecastList(BuildContext context, AppLanguage currentLanguage) {
    return Container(
      height: 260,
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Theme.of(context).colorScheme.secondary),
        ),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(40)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  Translations.get('today_forecast', currentLanguage),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => WeeklyForecast(
                          city: city,
                          currentValue: currentValue,
                          pastWeek: pastWeek,
                          next7days: next7days,
                        ),
                      ),
                    );
                  },
                  child: Text(
                    Translations.get('weekly_forecast', currentLanguage),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(),
          const SizedBox(height: 10),
          SizedBox(
            height: 165,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: hourly.length,
              itemBuilder: (context, index) {
                final hour = hourly[index];
                final now = DateTime.now();
                final hourTime = DateTime.parse(hour['time']);
                final isCurrentHour =
                    now.hour == hourTime.hour && now.day == hourTime.day;

                return Padding(
                  padding: const EdgeInsets.all(8),
                  child: Container(
                    width: 100,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: isCurrentHour
                          ? Colors.orangeAccent
                          : Colors.black38,
                      borderRadius: BorderRadius.circular(40),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          isCurrentHour
                              ? Translations.get('now', currentLanguage)
                              : formatTime(hour['time']),
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.secondary,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Image.network(
                          "https:${hour['condition']?['icon']}",
                          width: 40,
                          height: 40,
                          fit: BoxFit.cover,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "${hour['temp_c']} °C",
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.secondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
