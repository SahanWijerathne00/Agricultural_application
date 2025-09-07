import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class EducationalContentPage extends StatefulWidget {
  const EducationalContentPage({super.key});

  @override
  State<EducationalContentPage> createState() => _EducationalContentPageState();
}

class _EducationalContentPageState extends State<EducationalContentPage>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  int _expandedTileIndex = -1;
  String _selectedCategory = 'All';
  bool _isSinhala = false;

  // Translation maps
  final Map<String, String> _translations = {
    // Header
    'Learn & Grow': 'ඉගෙන ගන්න සහ වර්ධනය වන්න',

    // Tab labels
    'Rainfall': 'වර්ෂාව',
    'Crops': 'භෝග',
    'Tips': 'උපදෙස්',
    'FAQ': 'නිතර අසන ප්‍රශ්න',

    // Rainfall section
    'Understanding Rainfall Patterns': 'වර්ෂාපතනයේ රටා තේරුම් ගැනීම',
    'How AI predicts precipitation for your farm':
        'කෘත්‍රිම බුද්ධිය ඔබේ ගොවිතැන සඳහා වර්ෂාපතනය පුරෝකථනය කරන්නේ කෙසේද',
    'Rainfall Predictions': 'වර්ෂාපතන පුරෝකථන',
    'Learn how we forecast future rainfall patterns using historical data and trends.':
        'ඓතිහාසික දත්ත සහ ප්‍රවණතා භාවිතා කරමින් අපි අනාගත වර්ෂාපතන රටා පුරෝකථනය කරන ආකාරය ඉගෙන ගන්න.',
    '3-months Forecasting': 'මාස 3 පුරෝකථනය',
    '3 months accurate predictions using machine learning models trained on local weather data.':
        'දේශීය කාලගුණ දත්ත මත පුහුණු කරන ලද යන්ත්‍ර ඉගෙනීමේ ආකෘති භාවිතා කරමින් මාස 3 ක නිරවද්‍ය පුරෝකථන.',
    'Rainfall Intensity': 'වර්ෂාපතනයේ තීව්‍රතාව',
    'Rainfall Levels': 'වර්ෂාපතන මට්ටම්',
    '- Light: 0-2.5mm (Gentle rain or drizzle, typically no significant impact on daily activities.)':
        'සැහැල්ලු: 0-2.5mm (මෘදු වැසි හෝ පොද වැස්ස, සාමාන්‍යයෙන් දෛනික කටයුතුවලට සැලකිය යුතු බලපෑමක් නැත.)',
    '- Moderate: 2.6-10mm (Steady rain, may require an umbrella and could dampen the environment.)':
        '- මධ්‍යස්ථ: 2.6-10mm (ස්ථාවර වැසි, කුඩයක් අවශ්‍ය විය හැකි අතර පරිසරය තෙතමනය කළ හැකිය.)',
    '- Heavy: 10.1-50mm (Strong rain, may lead to localized flooding and disruptions in outdoor activities.)':
        '- තද: 10.1-50mm (දැඩි වර්ෂාව, ප්‍රාදේශීය ගංවතුර සහ එළිමහන් ක්‍රියාකාරකම් වලට බාධා ඇති කළ හැකිය.)',
    '- Extreme: 50mm+ (Very heavy rain, likely to cause flooding and severe disruptions.)':
        '- අධික: 50mm+ (ඉතා තද වර්ෂාව, ගංවතුර සහ දැඩි බාධා ඇති කිරීමට ඉඩ ඇත.)',
    'How Rainfall Affects Your Crops': 'වර්ෂාපතනය ඔබේ භෝගවලට බලපාන ආකාරය',
    'Watch our 5-minute guide on optimal irrigation planning':
        'ප්‍රශස්ත වාරිමාර්ග සැලසුම් කිරීම පිළිබඳ අපගේ මිනිත්තු 5 ක මාර්ගෝපදේශය බලන්න',
    'Monthly Rainfall Trends for Anuradhapura District (mm)':
        'අනුරාධපුර දිස්ත්‍රික්කයේ මාසික වර්ෂාපතන ප්‍රවණතා (මි.මී.)',
    'Monthly Rainfall Trends for Polonnaruwa District (mm)':
        'පොළොන්නරුව දිස්ත්‍රික්කයේ මාසික වර්ෂාපතන ප්‍රවණතා (මි.මී.)',
    'How Rainfall Affects Your Crops': 'වර්ෂාපතනය ඔබේ භෝගවලට බලපාන ආකාරය',
    'Watch our 5-minute guide on optimal irrigation planning':
        'ප්‍රශස්ත වාරිමාර්ග සැලසුම් කිරීම පිළිබඳ අපගේ මිනිත්තු 5 ක මාර්ගෝපදේශය බලන්න',
    'Monthly Rainfall Trends for Anuradhapura District (mm)':
        'අනුරාධපුර දිස්ත්‍රික්කයේ මාසික වර්ෂාපතන ප්‍රවණතා (මි.මී.)',
    'Monthly Rainfall Trends for Polonnaruwa District (mm)':
        'පොළොන්නරුව දිස්ත්‍රික්කයේ මාසික වර්ෂාපතන ප්‍රවණතා (මි.මී.)',

    // Crop categories
    'All': 'සියලු',
    'Yala': 'යල',
    'Maha': 'මහ',
    'Cash Crops': 'මුදල් භෝග',
    'Vegetables': 'එළවළු',

    // Crop details
    'Rice': 'සහල්',
    'Wheat': 'තිරිඟු',
    'Maize': 'ඉරිඟු',
    'Cotton': 'කපු',
    'Coconut': 'පොල්',
    'Tea': 'තේ',
    'Rubber': 'රබර්',
    'Sugarcane': 'උක්',
    'Onion': 'ළූණු',
    'Potato': 'අල',
    'Tomato': 'තක්කාලි',
    'Carrot': 'කැරට්',
    'Cabbage': 'ගෝවා',
    'Chili': 'මිරිස්',
    'Optimal:': 'ප්‍රශස්තම:',
    'Best Season:': 'හොඳම කන්නය:',
    'Soil:': 'පස:',
    'Both Seasons': 'දෙකන්නයම',
    'Get AI-Powered Crop Recommendations': 'AI බලගැන්වූ භෝග නිර්දේශ ලබා ගන්න',
    'Based on your location, soil type, and rainfall patterns':
        'ඔබේ ස්ථානය, පස් වර්ගය සහ වර්ෂාපතන රටා මත පදනම්ව',
    'Get Recommendations': 'නිර්දේශ ලබා ගන්න',

    // Tips categories
    'Water Management': 'ජල කළමනාකරණය',
    'Soil Preparation': 'පස සකස් කිරීම',
    'Pest Management': 'පළිබෝධ කළමනාකරණය',
    'Harvest Planning': 'අස්වැන්න සැලසුම් කිරීම',
    'Seasonal Farming Calendar': 'සෘතුමය ගොවිතැන දින දර්ශනය',
    'Month-by-month guide for optimal farming':
        'ප්‍රශස්ත ගොවිතැන සඳහා මාස අනුව මාර්ගෝපදේශනය',
    'View Seasonal Guide': 'සෘතුමය මාර්ගෝපදේශනය බලන්න',

    // FAQ
    'Have Questions?': 'ප්‍රශ්න තිබේද?',
    'Find answers to common farming queries':
        'සාමාන්‍ය ගොවිතැන් ප්‍රශ්න සඳහා පිළිතුරු සොයන්න',
    'How accurate are rainfall predictions?':
        'වර්ෂාපතන පුරෝකථන කෙතරම් නිරවද්‍යද?',
    'Our AI models achieve 80-90% accuracy for next 3 months forecasts and 85-95% for 3-day forecasts. Accuracy depends on specific location.':
        'අපගේ AI ආකෘති ඊළඟ මාස 3 පුරෝකථන සඳහා 80-90% නිරවද්‍යතාවයක් සහ දින 3 පුරෝකථන සඳහා 85-95% නිරවද්‍යතාවයක් ලබා ගනී. නිරවද්‍යතාව නිශ්චිත ස්ථානය මත රඳා පවතී.',
    'Which crops are best for low rainfall areas?':
        'අඩු වර්ෂාපතන ප්‍රදේශ සඳහා හොඳම භෝග මොනවාද?',
    'Millets, sorghum, pulses (chickpea, pigeon pea), and groundnut are drought-resistant crops suitable for areas with <500mm annual rainfall.':
        'මෙනේරි, සෝගම්, කඩල (කඩල, රත්තරන්), සහ රටකජු වාර්ෂික වර්ෂාපතනය මි.මී. 500කට වඩා අඩු ප්‍රදේශ සඳහා සුදුසු නියඟ-ප්‍රතිරෝධී භෝග වේ.',
    'How does the app recommend crops?': 'යෙදුම භෝග නිර්දේශ කරන්නේ කෙසේද?',
    'We analyze soil type, rainfall patterns for future months, temperature to suggest the most profitable crops.':
        'අපි පස් වර්ගය, අනාගත මාස සඳහා වර්ෂාපතන රටා, උෂ්ණත්වය විශ්ලේෂණය කර වඩාත්ම ලාභදායක භෝග යෝජනා කරමු.',
    'What is the ideal rainfall for farming?':
        'ගොවිතැන සඳහා පරිපූර්ණ වර්ෂාපතනය කුමක්ද?',
    'Most crops need 500-1200mm annual rainfall. Distribution matters more than total amount - regular moderate rain is better than heavy downpours.':
        'බොහෝ භෝග සඳහා වාර්ෂික වර්ෂාපතනය මි.මී. 500-1200 අවශ්‍ය වේ. සමස්ත ප්‍රමාණයට වඩා බෙදා හැරීම වැදගත් - නිතිපතා මධ්‍යම වර්ෂාව අධික වර්ෂාවට වඩා හොඳයි.',
    'How to protect crops from excess rainfall?':
        'අතිරික්ත වර්ෂාපතනයෙන් භෝග ආරක්ෂා කරන්නේ කෙසේද?',
    'Ensure proper drainage, create raised beds, use plastic mulch, apply fungicides preventively, and harvest mature crops early if heavy rain is forecasted.':
        'නිසි ජලාපවහනය සහතික කරන්න, උස් ගැබක් සාදන්න, ප්ලාස්ටික් ඔතාගේ භාවිතා කරන්න, फफුංග නාශක වැළැක්වීම සඳහා යොදන්න, සහ අධික වර්ෂාව පුරෝකථනය කළහොත් පරිණත භෝග ඉක්මනින් අස්වැන්න ගන්න.',
    'Can I get location-specific recommendations?':
        'මට ස්ථාන විශේෂිත නිර්දේශ ලබා ගත හැකිද?',
    'Yes! Enable location services for personalized predictions based on your exact farm location, local soil data, and microclimate conditions.':
        'ඔව්! ඔබගේ නිශ්චිත ගොවිපල ස්ථානය, දේශීය පස් දත්ත සහ ක්ෂුද්‍ර දේශගුණික තත්ත්වයන් මත පදනම්ව පුද්ගලීකරණය කරන ලද පුරෝකථන සඳහා ස්ථාන සේවා සක්‍රීය කරන්න.',
  };

  String _translate(String text) {
    return _isSinhala ? (_translations[text] ?? text) : text;
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? [const Color(0xFF1A1A2E), const Color(0xFF16213E)]
                : [const Color(0xFF1E3C72), const Color(0xFF2A5298)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              _buildTabBar(),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildRainfallForecasting(),
                    _buildCropRecommendations(),
                    _buildFarmingTips(),
                    _buildFAQSection(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: Text(
              _translate('Learn & Grow'),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Row(
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isSinhala = !_isSinhala;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _isSinhala ? 'EN' : 'සිං',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.school, color: Colors.white, size: 24),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
      ),
      child: TabBar(
        controller: _tabController,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF4CAF50), Color(0xFF45A049)],
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white60,
        tabs: [
          Tab(
            icon: const Icon(Icons.water_drop, size: 20),
            text: _translate('Rainfall'),
          ),
          Tab(
            icon: const Icon(Icons.grass, size: 20),
            text: _translate('Crops'),
          ),
          Tab(
            icon: const Icon(Icons.tips_and_updates, size: 20),
            text: _translate('Tips'),
          ),
          Tab(
            icon: const Icon(Icons.help_outline, size: 20),
            text: _translate('FAQ'),
          ),
        ],
      ),
    );
  }

  Widget _buildRainfallForecasting() {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionCard(
            _translate('Understanding Rainfall Patterns'),
            _translate('How AI predicts precipitation for your farm'),
            Icons.cloud_queue,
            [
              _buildInfoTile(
                _translate('Rainfall Predictions'),
                _translate(
                  'Learn how we forecast future rainfall patterns using historical data and trends.',
                ),
                Icons.timeline,
                const Color(0xFF2196F3),
              ),
              _buildInfoTile(
                _translate('3-months Forecasting'),
                _translate(
                  '3 months accurate predictions using machine learning models trained on local weather data.',
                ),
                Icons.access_time,
                const Color(0xFF00BCD4),
              ),
              _buildInfoTile(
                _translate('Rainfall Intensity'),
                _translate(
                  'Rainfall Levels:\n\n'
                  '- Light: 0-2.5mm (Gentle rain or drizzle, typically no significant impact on daily activities.)\n'
                  '- Moderate: 2.6-10mm (Steady rain, may require an umbrella and could dampen the environment.)\n'
                  '- Heavy: 10.1-50mm (Strong rain, may lead to localized flooding and disruptions in outdoor activities.)\n'
                  '- Extreme: 50mm+ (Very heavy rain, likely to cause flooding and severe disruptions.)',
                ),
                Icons.speed,
                const Color(0xFF009688),
              ),
            ],
          ),

          const SizedBox(height: 16),
          _buildRainfallChart(),
        ],
      ),
    );
  }

  Widget _buildCropRecommendations() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildFilterChips(),
        const SizedBox(height: 16),
        // Traditional Crops
        _buildCropCard(
          _translate('Rice'),
          '${_translate('Optimal:')} 150-200mm/month',
          '${_translate('Best Season:')} ${_translate('Both Seasons')}',
          '${_translate('Soil:')} Clay loam, pH 5.5-6.5',
          const Color(0xFF8BC34A),
          Icons.grass,
        ),
        _buildCropCard(
          _translate('Wheat'),
          '${_translate('Optimal:')} 50-75mm/month',
          '${_translate('Best Season:')} ${_translate('Yala')} (Oct-March)',
          '${_translate('Soil:')} Sandy loam, pH 6.0-7.0',
          const Color(0xFFFFC107),
          Icons.grain,
        ),
        _buildCropCard(
          _translate('Maize'),
          '${_translate('Optimal:')} 80-110mm/month',
          '${_translate('Best Season:')} ${_translate('Both Seasons')}',
          '${_translate('Soil:')} Well-drained, pH 5.8-7.0',
          const Color(0xFFFFB300),
          Icons.agriculture,
        ),
        _buildCropCard(
          _translate('Pumpkin'),
          '${_translate('Optimal:')} 60-100mm/month',
          '${_translate('Best Season:')} April-October',
          '${_translate('Soil:')} Black cotton soil, pH 5.8-8.0',
          const Color(0xFF8BC34A),
          Icons.filter_vintage,
        ),
        // Cash Crops
        _buildCropCard(
          _translate('Coconut'),
          '${_translate('Optimal:')} 130-200mm/month',
          '${_translate('Best Season:')} Year-round',
          '${_translate('Soil:')} Sandy loam, pH 5.2-8.0',
          const Color(0xFF795548),
          Icons.eco,
        ),
        _buildCropCard(
          _translate('Tea'),
          '${_translate('Optimal:')} 125-150mm/month',
          '${_translate('Best Season:')} April-June, Oct-Nov',
          '${_translate('Soil:')} Well-drained acidic, pH 4.5-6.0',
          const Color(0xFF4CAF50),
          Icons.local_cafe,
        ),
        _buildCropCard(
          _translate('Rubber'),
          '${_translate('Optimal:')} 150-250mm/month',
          '${_translate('Best Season:')} Year-round',
          '${_translate('Soil:')} Well-drained laterite, pH 4.5-6.5',
          const Color(0xFF607D8B),
          Icons.nature,
        ),
        _buildCropCard(
          _translate('Sugarcane'),
          '${_translate('Optimal:')} 75-150mm/month',
          '${_translate('Best Season:')} April-July',
          '${_translate('Soil:')} Deep fertile loam, pH 6.0-7.5',
          const Color(0xFF8BC34A),
          Icons.grass_outlined,
        ),
        // Vegetables
        _buildCropCard(
          _translate('Onion'),
          '${_translate('Optimal:')} 25-50mm/month',
          '${_translate('Best Season:')} ${_translate('Yala')} (Apr-Sep)',
          '${_translate('Soil:')} Sandy loam, pH 6.0-7.0',
          const Color(0xFFE91E63),
          Icons.circle,
        ),
        _buildCropCard(
          _translate('Potato'),
          '${_translate('Optimal:')} 50-70mm/month',
          '${_translate('Best Season:')} ${_translate('Yala')} (Apr-July)',
          '${_translate('Soil:')} Sandy loam, pH 5.2-6.4',
          const Color(0xFF795548),
          Icons.circle_outlined,
        ),
        _buildCropCard(
          _translate('Tomato'),
          '${_translate('Optimal:')} 60-80mm/month',
          '${_translate('Best Season:')} ${_translate('Both Seasons')}',
          '${_translate('Soil:')} Well-drained loam, pH 6.0-7.0',
          const Color(0xFFFF5722),
          Icons.circle,
        ),
        _buildCropCard(
          _translate('Carrot'),
          '${_translate('Optimal:')} 30-50mm/month',
          '${_translate('Best Season:')} ${_translate('Yala')} (May-Aug)',
          '${_translate('Soil:')} Sandy loam, pH 6.0-6.8',
          const Color(0xFFFF9800),
          Icons.agriculture_outlined,
        ),
        _buildCropCard(
          _translate('Cabbage'),
          '${_translate('Optimal:')} 60-90mm/month',
          '${_translate('Best Season:')} ${_translate('Yala')} (Apr-July)',
          '${_translate('Soil:')} Rich loam, pH 6.0-6.5',
          const Color(0xFF4CAF50),
          Icons.local_florist,
        ),
        _buildCropCard(
          _translate('Chili'),
          '${_translate('Optimal:')} 60-100mm/month',
          '${_translate('Best Season:')} ${_translate('Both Seasons')}',
          '${_translate('Soil:')} Well-drained loam, pH 6.0-7.0',
          const Color(0xFFFF5722),
          Icons.local_fire_department,
        ),
      ],
    );
  }

  Widget _buildFarmingTips() {
    final List<Map<String, dynamic>> tipCategories = [
      {
        'title': _translate('Water Management'),
        'icon': Icons.water,
        'color': const Color(0xFF2196F3),
        'tips': [
          'Install rain gauges to track actual rainfall',
          'Use mulching to reduce water evaporation',
          'Implement drip irrigation for water efficiency',
          'Create water harvesting structures',
        ],
      },
      {
        'title': _translate('Soil Preparation'),
        'icon': Icons.landscape,
        'color': const Color(0xFF795548),
        'tips': [
          'Test soil pH before planting season',
          'Add organic matter to improve water retention',
          'Practice crop rotation for soil health',
          'Use cover crops during off-season',
        ],
      },
      {
        'title': _translate('Pest Management'),
        'icon': Icons.bug_report,
        'color': const Color(0xFF4CAF50),
        'tips': [
          'Monitor humidity levels after rainfall',
          'Apply preventive fungicides before rain',
          'Use integrated pest management (IPM)',
          'Maintain field sanitation',
        ],
      },
      {
        'title': _translate('Harvest Planning'),
        'icon': Icons.agriculture,
        'color': const Color(0xFFFF9800),
        'tips': [
          'Check 10-day forecast before harvesting',
          'Harvest at optimal moisture content',
          'Prepare storage facilities in advance',
          'Plan transportation during dry periods',
        ],
      },
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ...tipCategories.map(
          (category) => _buildTipCategory(
            category['title'],
            category['icon'],
            category['color'],
            List<String>.from(category['tips']),
          ),
        ),
        const SizedBox(height: 16),
        _buildSeasonalGuide(),
      ],
    );
  }

  Widget _buildFAQSection() {
    final faqs = [
      {
        'question': _translate('How accurate are rainfall predictions?'),
        'answer': _translate(
          'Our AI models achieve 80-90% accuracy for next 3 months forecasts and 85-95% for 3-day forecasts. Accuracy depends on specific location.',
        ),
      },
      {
        'question': _translate('Which crops are best for low rainfall areas?'),
        'answer': _translate(
          'Millets, sorghum, pulses (chickpea, pigeon pea), and groundnut are drought-resistant crops suitable for areas with <500mm annual rainfall.',
        ),
      },
      {
        'question': _translate('How does the app recommend crops?'),
        'answer': _translate(
          'We analyze soil type, rainfall patterns for future months, temperature to suggest the most profitable crops.',
        ),
      },
      {
        'question': _translate('What is the ideal rainfall for farming?'),
        'answer': _translate(
          'Most crops need 500-1200mm annual rainfall. Distribution matters more than total amount - regular moderate rain is better than heavy downpours.',
        ),
      },
      {
        'question': _translate('How to protect crops from excess rainfall?'),
        'answer': _translate(
          'Ensure proper drainage, create raised beds, use plastic mulch, apply fungicides preventively, and harvest mature crops early if heavy rain is forecasted.',
        ),
      },
      {
        'question': _translate('Can I get location-specific recommendations?'),
        'answer': _translate(
          'Yes! Enable location services for personalized predictions based on your exact farm location, local soil data, and microclimate conditions.',
        ),
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: faqs.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF4CAF50), Color(0xFF45A049)],
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                const Icon(Icons.help_center, color: Colors.white, size: 32),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _translate('Have Questions?'),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _translate('Find answers to common farming queries'),
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }

        final faq = faqs[index - 1];
        return _buildFAQTile(faq['question']!, faq['answer']!, index - 1);
      },
    );
  }

  Widget _buildSectionCard(
    String title,
    String subtitle,
    IconData icon,
    List<Widget> children,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF2A2A3E)
            : Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF2196F3).withOpacity(0.1),
                  const Color(0xFF00BCD4).withOpacity(0.1),
                ],
              ),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2196F3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: isDark
                              ? Colors.white
                              : const Color(0xFF1E3C72),
                        ),
                      ),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 14,
                          color: isDark ? Colors.white70 : Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoTile(
    String title,
    String description,
    IconData icon,
    Color color,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : color.withOpacity(0.9),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 13,
                    color: isDark ? Colors.white70 : Colors.grey[700],
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoSection(String title, String description, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Container(
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.blue.withOpacity(0.3),
                  Colors.purple.withOpacity(0.3),
                ],
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: Colors.white, size: 48),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRainfallChart() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Data for Anuradhapura District
    List<Map<String, double>> anuradhapuraData = [
      {'Jan': 50},
      {'Feb': 40},
      {'Mar': 60},
      {'Apr': 240},
      {'May': 80},
      {'Jun': 20},
      {'Jul': 40},
      {'Aug': 50},
      {'Sep': 120},
      {'Oct': 180},
      {'Nov': 260},
      {'Dec': 150},
    ];

    // Data for Polonnaruwa District
    List<Map<String, double>> polonnaruwaData = [
      {'Jan': 60},
      {'Feb': 50},
      {'Mar': 70},
      {'Apr': 220},
      {'May': 90},
      {'Jun': 30},
      {'Jul': 50},
      {'Aug': 60},
      {'Sep': 130},
      {'Oct': 190},
      {'Nov': 250},
      {'Dec': 160},
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2A2A3E) : Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _translate(
              'Monthly Rainfall Trends for Anuradhapura District (mm)',
            ),
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 200,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(
                  width: 30,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(6, (index) {
                      double yValue = (250 - index * 50).toDouble();
                      return Text(
                        '${yValue.toInt()}',
                        style: TextStyle(
                          fontSize: 10,
                          color: isDark ? Colors.white70 : Colors.grey[600],
                        ),
                      );
                    }),
                  ),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: anuradhapuraData.map((data) {
                      String month = data.keys.first;
                      double rainfall = data[month]! / 260;
                      return _buildBar(
                        month,
                        rainfall,
                        const Color(0xFF2196F3),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
          Text(
            _translate('Monthly Rainfall Trends for Polonnaruwa District (mm)'),
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 200,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(
                  width: 30,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(6, (index) {
                      double yValue = (250 - index * 50).toDouble();
                      return Text(
                        '${yValue.toInt()}',
                        style: TextStyle(
                          fontSize: 10,
                          color: isDark ? Colors.white70 : Colors.grey[600],
                        ),
                      );
                    }),
                  ),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: polonnaruwaData.map((data) {
                      String month = data.keys.first;
                      double rainfall = data[month]! / 260;
                      return _buildBar(
                        month,
                        rainfall,
                        const Color(0xFF4CAF50),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBar(String label, double height, Color color) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 20,
          height: 150 * height,
          decoration: BoxDecoration(
            color: color,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(5)),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: isDark ? Colors.white70 : Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildFilterChips() {
    final categories = [
      _translate('All'),
      _translate('Yala'),
      _translate('Maha'),
      _translate('Cash Crops'),
      _translate('Vegetables'),
    ];

    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected =
              _selectedCategory == category ||
              (_selectedCategory == 'All' && category == _translate('All'));
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategory = category;
              });
            },
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF4CAF50)
                    : Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFF4CAF50)
                      : Colors.white.withOpacity(0.3),
                ),
              ),
              child: Text(
                category,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.white70,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCropCard(
    String name,
    String rainfall,
    String season,
    String soil,
    Color color,
    IconData icon,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2A2A3E) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 100,
            height: 120,
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(20),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: color, size: 40),
                const SizedBox(height: 8),
                Text(
                  name,
                  style: TextStyle(
                    color: color.withOpacity(0.8),
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCropInfo(Icons.water_drop, rainfall, Colors.blue),
                  const SizedBox(height: 8),
                  _buildCropInfo(Icons.calendar_today, season, Colors.orange),
                  const SizedBox(height: 8),
                  _buildCropInfo(Icons.landscape, soil, Colors.brown),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCropInfo(IconData icon, String text, Color color) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 12,
              color: isDark ? Colors.white70 : Colors.black87,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTipCategory(
    String title,
    IconData icon,
    Color color,
    List<String> tips,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2A2A3E) : Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          children: tips
              .map(
                (tip) => Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(top: 6),
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          tip,
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.5,
                            color: isDark ? Colors.white70 : Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }

  Widget _buildSeasonalGuide() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF6B6B), Color(0xFFFF8E53)],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Icon(Icons.calendar_month, color: Colors.white, size: 40),
          const SizedBox(height: 16),
          Text(
            _translate('Seasonal Farming Calendar'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _translate('Month-by-month guide for optimal farming'),
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              HapticFeedback.lightImpact();
              // Navigate to Seasonal Guide Details or related page
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFFFF6B6B),
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
            ),
            child: Text(
              _translate('View Seasonal Guide'),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFAQTile(String question, String answer, int index) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isExpanded = _expandedTileIndex == index;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2A2A3E) : Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          key: Key('faq_$index'),
          initiallyExpanded: isExpanded,
          onExpansionChanged: (expanded) {
            setState(() {
              _expandedTileIndex = expanded ? index : -1;
            });
          },
          title: Text(
            question,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 15,
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                answer,
                style: TextStyle(
                  fontSize: 14,
                  color: isDark ? Colors.white70 : Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
