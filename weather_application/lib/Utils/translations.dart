// lib/Utils/translations.dart
import 'package:weather_application/Provider/language_provider.dart';

class Translations {
  static final Map<String, Map<String, String>> _translations = {
    'english': {
      // App Bar
      'search_city': 'Search City',
      'menu_options': 'Menu Options',

      // Menu Options
      'profile': 'Profile',
      'manage_account': 'Manage your account',
      'language': 'Language',
      'choose_language': 'Choose your language',
      'settings': 'Settings',
      'app_preferences': 'App preferences & more',

      // Navigation
      'home': 'Home',
      '3_month': '3-Month',
      'crop_tips': 'Crop Tips',
      'education': 'Education',
      'contact': 'Contact',

      // Weather Info
      'feels_like': 'Feels like',
      'humidity': 'Humidity',
      'wind': 'Wind',
      'max_temp': 'Max Temp',
      'precipitation': 'Precipitation',
      'no_data': 'No data',
      'no_data_available': 'No data available.',
      'now': 'Now',

      // Forecast
      'today_forecast': 'Today Forecast',
      'weekly_forecast': 'Weekly Forecast',

      // Messages
      'city_not_found':
          'City not found or invalid. Please enter a valid city name.',
      'enter_city_name': 'Please enter a city name.',
      'profile_coming_soon': 'Profile feature coming soon!',
      'language_selection_coming_soon': 'Language selection coming soon!',
      'settings_coming_soon': 'Settings feature coming soon!',

      // Settings Page
      'app_settings': 'App Settings',
      'general': 'General',
      'appearance': 'Appearance',
      'notifications': 'Notifications',
      'push_notifications': 'Push Notifications',
      'weather_alerts': 'Weather Alerts',
      'daily_forecast': 'Daily Forecast',
      'location': 'Location',
      'auto_detect': 'Auto-detect Location',
      'temperature_unit': 'Temperature Unit',
      'celsius': 'Celsius',
      'fahrenheit': 'Fahrenheit',
      'about': 'About',
      'app_version': 'App Version',
      'privacy_policy': 'Privacy Policy',
      'terms_service': 'Terms of Service',

      // Language Selection
      'select_language': 'Select Language',
      'english': 'English',
      'sinhala': 'Sinhala',

      // Contact Page
      'contact_us': 'Contact Us',
      'get_in_touch': 'Get in Touch',
      'email': 'Email',
      'phone': 'Phone',
      'address': 'Address',
      'send_message': 'Send Message',
      'your_name': 'Your Name',
      'your_email': 'Your Email',
      'subject': 'Subject',
      'message': 'Message',
      'send': 'Send',
    },
    'sinhala': {
      // App Bar
      'search_city': 'නගරය සොයන්න',
      'menu_options': 'මෙනු විකල්ප',

      // Menu Options
      'profile': 'පැතිකඩ',
      'manage_account': 'ඔබේ ගිණුම කළමනාකරණය කරන්න',
      'language': 'භාෂාව',
      'choose_language': 'ඔබේ භාෂාව තෝරන්න',
      'settings': 'සැකසීම්',
      'app_preferences': 'යෙදුම් මනාපයන් සහ තවත්',

      // Navigation
      'home': 'මුල් පිටුව',
      '3-month Forecasting': 'මාස 3ක පුරෝකථනය',
      'Crop Recommendation': 'බෝග උපදෙස්',
      'Educational Content': 'අධ්‍යාපනික අන්තර්ගත',
      'Contact Details': 'සම්බන්ධතා',

      // Weather Info
      'feels_like': 'දැනෙන්නේ',
      'humidity': 'තෙතමනය',
      'wind': 'සුලඟ',
      'max_temp': 'උපරිම උෂ්ණත්වය',
      'precipitation': 'වර්ෂාපතනය',
      'no_data': 'දත්ත නැත',
      'no_data_available': 'දත්ත ලබා ගත නොහැකිය.',
      'now': 'දැන්',

      // Forecast
      'today_forecast': 'අද පුරෝකථනය',
      'weekly_forecast': 'සතියේ පුරෝකථනය',

      // Messages
      'city_not_found':
          'නගරය සොයා ගත නොහැක හෝ වලංගු නොවේ. කරුණාකර වලංගු නගර නාමයක් ඇතුළත් කරන්න.',
      'enter_city_name': 'කරුණාකර නගර නාමයක් ඇතුළත් කරන්න.',
      'profile_coming_soon': 'පැතිකඩ විශේෂාංගය ඉදිරියේදී!',
      'language_selection_coming_soon': 'භාෂා තේරීම ඉදිරියේදී!',
      'settings_coming_soon': 'සැකසීම් විශේෂාංගය ඉදිරියේදී!',

      // Settings Page
      'app_settings': 'යෙදුම් සැකසීම්',
      'general': 'සාමාන්‍ය',
      'appearance': 'පෙනුම',
      'notifications': 'දැනුම්දීම්',
      'push_notifications': 'තල්ලු දැනුම්දීම්',
      'weather_alerts': 'කාලගුණ අනතුරු ඇඟවීම්',
      'daily_forecast': 'දිනපතා පුරෝකථනය',
      'location': 'ස්ථානය',
      'auto_detect': 'ස්වයංක්‍රීය ස්ථාන හඳුනාගැනීම',
      'temperature_unit': 'උෂ්ණත්ව ඒකකය',
      'celsius': 'සෙල්සියස්',
      'fahrenheit': 'ෆැරන්හයිට්',
      'about': 'පිළිබඳව',
      'app_version': 'යෙදුම් අනුවාදය',
      'privacy_policy': 'රහස්‍යතා ප්‍රතිපත්තිය',
      'terms_service': 'සේවා කොන්දේසි',

      // Language Selection
      'select_language': 'භාෂාව තෝරන්න',
      'english': 'English',
      'sinhala': 'සිංහල',

      // Contact Page
      'contact_us': 'අප හා සම්බන්ධ වන්න',
      'get_in_touch': 'සම්බන්ධ වන්න',
      'email': 'විද්‍යුත් තැපෑල',
      'phone': 'දුරකථනය',
      'address': 'ලිපිනය',
      'send_message': 'පණිවිඩය යවන්න',
      'your_name': 'ඔබේ නම',
      'your_email': 'ඔබේ විද්‍යුත් තැපෑල',
      'subject': 'විෂයය',
      'message': 'පණිවිඩය',
      'send': 'යවන්න',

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
    },
  };

  static String get(String key, AppLanguage language) {
    final languageKey = language == AppLanguage.sinhala ? 'sinhala' : 'english';
    return _translations[languageKey]?[key] ?? key;
  }
}
