// lib/View/contact_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_application/Provider/language_provider.dart';
import 'package:weather_application/Utils/translations.dart';

class ContactPage extends ConsumerStatefulWidget {
  const ContactPage({super.key});

  @override
  ConsumerState<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends ConsumerState<ContactPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _problemController = TextEditingController();

  String _selectedDistrict = 'Anuradhapura';
  String _selectedProblemType = 'Crop Disease';

  // Translation maps for new fields
  final Map<String, String> _translations = {
    // Form labels
    'Report Agricultural Problem': 'කෘෂිකාර්මික ගැටලුව වාර්තා කරන්න',
    'Get Expert Help': 'ප්‍රවීණ උපකාර ලබා ගන්න',
    'Submit Problem': 'ගැටලුව ඉදිරිපත් කරන්න',
    'Your Name': 'ඔබේ නම',
    'Phone Number': 'දුරකථන අංකය',
    'District': 'දිස්ත්‍රික්කය',
    'Address': 'ලිපිනය',
    'Problem Type': 'ගැටලුවේ වර්ගය',
    'Problem Description': 'ගැටලුවේ විස්තරය',
    'Submit': 'ඉදිරිපත් කරන්න',

    // Problem types
    'Crop Disease': 'භෝග රෝග',
    'Pest Control': 'පළිබෝධ පාලනය',
    'Fertilizer Issues': 'පොහොර ගැටලු',
    'Soil Problems': 'පස් ගැටලු',
    'Irrigation Issues': 'වාරිමාර්ග ගැටලු',
    'Weather Related': 'කාලගුණික ගැටලු',
    'Other': 'වෙනත්',

    // Districts
    'Anuradhapura': 'අනුරාධපුරය',
    'Polonnaruwa': 'පොළොන්නරුව',

    // Contact sections
    'Agricultural Offices': 'කෘෂිකර්ම කාර්යාල',
    'Contact Details': 'සම්බන්ධතා විස්තර',
    'Office Hours': 'කාර්යාල වේලාව',
    'Monday to Friday: 8:00 AM - 4:00 PM':
        'සඳුදා සිට සිකුරාදා: පෙ.ව. 8:00 - ප.ව. 4:00',

    // Success/Error messages
    'Problem submitted successfully! We will contact you soon.':
        'ගැටලුව සාර්ථකව ඉදිරිපත් කරන ලදී! අපි ඉක්මනින් ඔබව සම්බන්ධ කර ගන්නෙමු.',
    'Please fill all required fields': 'කරුණාකර සියලු අවශ්‍ය ක්ෂේත්‍ර පිරවන්න',
    'Please enter a valid phone number':
        'කරුණාකර වලංගු දුරකථන අංකයක් ඇතුළත් කරන්න',
  };

  String _translate(String text, String currentLanguage) {
    if (currentLanguage == 'sinhala') {
      return _translations[text] ?? text;
    }
    return text;
  }

  final List<Map<String, String>> _districts = [
    {'en': 'Anuradhapura', 'si': 'අනුරාධපුරය'},
    {'en': 'Polonnaruwa', 'si': 'පොළොන්නරුව'},
  ];

  final List<Map<String, String>> _problemTypes = [
    {'en': 'Crop Disease', 'si': 'භෝග රෝග'},
    {'en': 'Pest Control', 'si': 'පළිබෝධ පාලනය'},
    {'en': 'Fertilizer Issues', 'si': 'පොහොර ගැටලු'},
    {'en': 'Soil Problems', 'si': 'පස් ගැටලු'},
    {'en': 'Irrigation Issues', 'si': 'වාරිමාර්ග ගැටලු'},
    {'en': 'Weather Related', 'si': 'කාලගුණික ගැටලු'},
    {'en': 'Other', 'si': 'වෙනත්'},
  ];

  final List<Map<String, dynamic>> _agriculturalOffices = [
    {
      'district': 'Anuradhapura',
      'districtSi': 'අනුරාධපුරය',
      'office': 'District Agriculture Office - Anuradhapura',
      'officeSi': 'දිස්ත්‍රික් කෘෂිකර්ම කාර්යාලය - අනුරාධපුරය',
      'phone': '+94 25 222 2271',
      'email': 'dao.anuradhapura@doa.gov.lk',
      'address': 'New Town, Anuradhapura',
      'addressSi': 'නව නගරය, අනුරාධපුරය',
      'colors': [Colors.green, Colors.lightGreen],
    },
    {
      'district': 'Polonnaruwa',
      'districtSi': 'පොළොන්නරුව',
      'office': 'District Agriculture Office - Polonnaruwa',
      'officeSi': 'දිස්ත්‍රික් කෘෂිකර්ම කාර්යාලය - පොළොන්නරුව',
      'phone': '+94 27 222 3456',
      'email': 'dao.polonnaruwa@doa.gov.lk',
      'address': 'New Town, Polonnaruwa',
      'addressSi': 'නව නගරය, පොළොන්නරුව',
      'colors': [Colors.blue, Colors.lightBlue],
    },
    {
      'district': 'Kekirawa',
      'districtSi': 'කැකිරාව',
      'office': 'District Agriculture Office - Kekirawa',
      'officeSi': 'දිස්ත්‍රික් කෘෂිකර්ම කාර්යාලය - කැකිරාව',
      'phone': '+94 37 222 1234',
      'email': 'dao.kekirawa@doa.gov.lk',
      'address': 'Wayamba Province, Kekirawa',
      'addressSi': 'වයඹ පළාත, කැකිරාව',
      'colors': [Colors.orange, Colors.deepOrange],
    },
    {
      'district': 'Medirigiriya',
      'districtSi': 'මැදිරිගිරිය',
      'office': 'District Agriculture Office - Medirigiriya',
      'officeSi': 'දිස්ත්‍රික් කෘෂිකර්ම කාර්යාලය - මැදිරිගිරිය',
      'phone': '+94 32 226 5678',
      'email': 'dao.medirigiriya@doa.gov.lk',
      'address': 'Main Street, Medirigiriya',
      'addressSi': 'ප්‍රධාන පාර, මැදිරිගිරිය',
      'colors': [Colors.purple, Colors.deepPurple],
    },
    {
      'district': 'Higurakgoda',
      'districtSi': 'හිගුරක්කොඩ',
      'office': 'District Agriculture Office - Higurakgoda',
      'officeSi': 'දිස්ත්‍රික් කෘෂිකර්ම කාර්යාලය - හිගුරක්කොඩ',
      'phone': '+94 66 222 9876',
      'email': 'dao.higurakgoda@doa.gov.lk',
      'address': 'King Street, Higurakgoda',
      'addressSi': 'කිං පාර, හිගුරක්කොඩ',
      'colors': [Colors.teal, Colors.cyan],
    },
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _problemController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentLanguage = ref.watch(languageProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isEnglish = currentLanguage != AppLanguage.sinhala;

    // Color selection based on theme
    Color textColor = isDark ? Colors.white : Colors.black;
    Color iconColor = isDark ? Colors.white : Colors.black;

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
                            colors: [Colors.teal, Colors.cyan],
                          ),
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.teal.withOpacity(0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Text(
                        _translate(
                          'Report Agricultural Problem',
                          isEnglish ? 'english' : 'sinhala',
                        ),
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                          shadows: [
                            Shadow(
                              color: Colors.black.withOpacity(0.3),
                              offset: const Offset(2, 2),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Contact Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Get Expert Help Header
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(25),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: isDark
                                ? [
                                    Colors.green.withOpacity(0.3),
                                    Colors.lightGreen.withOpacity(0.3),
                                  ]
                                : [
                                    Colors.white.withOpacity(0.4),
                                    Colors.white.withOpacity(0.2),
                                  ],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.green.withOpacity(0.3),
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Colors.green, Colors.lightGreen],
                                ),
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: const Icon(
                                Icons.agriculture,
                                color: Colors.white,
                                size: 40,
                              ),
                            ),
                            const SizedBox(height: 15),
                            Text(
                              _translate(
                                'Get Expert Help',
                                isEnglish ? 'english' : 'sinhala',
                              ),
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: textColor,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              isEnglish
                                  ? 'Report your farming problems and get assistance from agricultural experts'
                                  : 'ඔබේ ගොවිතැන් ගැටලු වාර්තා කර කෘෂිකර්ම ප්‍රවීණයන්ගේ සහාය ලබා ගන්න',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 30),

                      // Problem Report Form
                      Container(
                        padding: const EdgeInsets.all(25),
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.grey.shade800.withOpacity(0.5)
                              : Colors.white.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.green.withOpacity(0.3),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [
                                          Colors.green,
                                          Colors.lightGreen,
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Icon(
                                      Icons.report_problem,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                  Text(
                                    _translate(
                                      'Submit Problem',
                                      isEnglish ? 'english' : 'sinhala',
                                    ),
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: textColor,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 25),

                              _buildTextField(
                                controller: _nameController,
                                label: _translate(
                                  'Your Name',
                                  isEnglish ? 'english' : 'sinhala',
                                ),
                                icon: Icons.person,
                                isDark: isDark,
                                validator: (value) {
                                  if (value?.isEmpty ?? true) {
                                    return isEnglish
                                        ? 'Please enter your name'
                                        : 'කරුණාකර ඔබේ නම ඇතුළත් කරන්න';
                                  }
                                  return null;
                                },
                              ),

                              const SizedBox(height: 20),

                              _buildTextField(
                                controller: _phoneController,
                                label: _translate(
                                  'Phone Number',
                                  isEnglish ? 'english' : 'sinhala',
                                ),
                                icon: Icons.phone,
                                isDark: isDark,
                                keyboardType: TextInputType.phone,
                                validator: (value) {
                                  if (value?.isEmpty ?? true) {
                                    return isEnglish
                                        ? 'Please enter your phone number'
                                        : 'කරුණාකර ඔබේ දුරකථන අංකය ඇතුළත් කරන්න';
                                  }
                                  if (!RegExp(
                                    r'^\+?[0-9]{10,15}$',
                                  ).hasMatch(value!)) {
                                    return _translate(
                                      'Please enter a valid phone number',
                                      isEnglish ? 'english' : 'sinhala',
                                    );
                                  }
                                  return null;
                                },
                              ),

                              const SizedBox(height: 20),

                              _buildDropdown(
                                value: _selectedDistrict,
                                label: _translate(
                                  'District',
                                  isEnglish ? 'english' : 'sinhala',
                                ),
                                icon: Icons.location_on,
                                isDark: isDark,
                                items: _districts.map((district) {
                                  return DropdownMenuItem<String>(
                                    value: district['en'],
                                    child: Text(
                                      isEnglish
                                          ? district['en']!
                                          : district['si']!,
                                      style: TextStyle(color: textColor),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (String? newValue) {
                                  setState(() {
                                    _selectedDistrict = newValue!;
                                  });
                                },
                              ),

                              const SizedBox(height: 20),

                              _buildTextField(
                                controller: _addressController,
                                label: _translate(
                                  'Address',
                                  isEnglish ? 'english' : 'sinhala',
                                ),
                                icon: Icons.home,
                                isDark: isDark,
                                maxLines: 2,
                                validator: (value) {
                                  if (value?.isEmpty ?? true) {
                                    return isEnglish
                                        ? 'Please enter your address'
                                        : 'කරුණාකර ඔබේ ලිපිනය ඇතුළත් කරන්න';
                                  }
                                  return null;
                                },
                              ),

                              const SizedBox(height: 20),

                              _buildDropdown(
                                value: _selectedProblemType,
                                label: _translate(
                                  'Problem Type',
                                  isEnglish ? 'english' : 'sinhala',
                                ),
                                icon: Icons.category,
                                isDark: isDark,
                                items: _problemTypes.map((problemType) {
                                  return DropdownMenuItem<String>(
                                    value: problemType['en'],
                                    child: Text(
                                      isEnglish
                                          ? problemType['en']!
                                          : problemType['si']!,
                                      style: TextStyle(color: textColor),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (String? newValue) {
                                  setState(() {
                                    _selectedProblemType = newValue!;
                                  });
                                },
                              ),

                              const SizedBox(height: 20),

                              _buildTextField(
                                controller: _problemController,
                                label: _translate(
                                  'Problem Description',
                                  isEnglish ? 'english' : 'sinhala',
                                ),
                                icon: Icons.description,
                                isDark: isDark,
                                maxLines: 4,
                                validator: (value) {
                                  if (value?.isEmpty ?? true) {
                                    return isEnglish
                                        ? 'Please describe your problem'
                                        : 'කරුණාකර ඔබේ ගැටලුව විස්තර කරන්න';
                                  }
                                  return null;
                                },
                              ),

                              const SizedBox(height: 30),

                              // Submit Button
                              SizedBox(
                                width: double.infinity,
                                height: 55,
                                child: ElevatedButton(
                                  onPressed: () {
                                    if (_formKey.currentState?.validate() ??
                                        false) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            _translate(
                                              'Problem submitted successfully! We will contact you soon.',
                                              isEnglish ? 'english' : 'sinhala',
                                            ),
                                          ),
                                          backgroundColor: Colors.green,
                                          duration: const Duration(seconds: 3),
                                        ),
                                      );

                                      // Clear form
                                      _nameController.clear();
                                      _phoneController.clear();
                                      _addressController.clear();
                                      _problemController.clear();
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.transparent,
                                    shadowColor: Colors.transparent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                  ),
                                  child: Ink(
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [
                                          Colors.green,
                                          Colors.lightGreen,
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Container(
                                      alignment: Alignment.center,
                                      child: Text(
                                        _translate(
                                          'Submit',
                                          isEnglish ? 'english' : 'sinhala',
                                        ),
                                        style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // Agricultural Offices Section
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.grey.shade800.withOpacity(0.5)
                              : Colors.white.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.blue.withOpacity(0.3),
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [Colors.blue, Colors.lightBlue],
                                    ),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: const Icon(
                                    Icons.business,
                                    color: Colors.white,
                                    size: 24,
                                  ),
                                ),
                                const SizedBox(width: 15),
                                Text(
                                  _translate(
                                    'Agricultural Offices',
                                    isEnglish ? 'english' : 'sinhala',
                                  ),
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: textColor,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _translate(
                                'Office Hours',
                                isEnglish ? 'english' : 'sinhala',
                              ),
                              style: TextStyle(
                                fontSize: 14,
                                color: textColor.withOpacity(0.7),
                              ),
                            ),
                            Text(
                              _translate(
                                'Monday to Friday: 8:00 AM - 4:00 PM',
                                isEnglish ? 'english' : 'sinhala',
                              ),
                              style: TextStyle(
                                fontSize: 14,
                                color: textColor.withOpacity(0.7),
                              ),
                            ),
                            const SizedBox(height: 20),

                            ..._agriculturalOffices.map(
                              (office) => _buildContactInfo(
                                context: context,
                                icon: Icons.agriculture,
                                title: isEnglish
                                    ? office['office']
                                    : office['officeSi'],
                                phone: office['phone'],
                                email: office['email'],
                                address: isEnglish
                                    ? office['address']
                                    : office['addressSi'],
                                gradientColors: List<Color>.from(
                                  office['colors'],
                                ),
                                isDark: isDark,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),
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
}

Widget _buildContactInfo({
  required BuildContext context,
  required IconData icon,
  required String title,
  required String phone,
  required String email,
  required String address,
  required List<Color> gradientColors,
  required bool isDark,
}) {
  return Container(
    margin: const EdgeInsets.only(bottom: 15),
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: isDark
          ? const Color.fromARGB(255, 255, 254, 254).withOpacity(0.3)
          : Colors.white.withOpacity(0.2),
      borderRadius: BorderRadius.circular(15),
      border: Border.all(color: gradientColors[0].withOpacity(0.3), width: 1.5),
      boxShadow: [
        BoxShadow(
          color: gradientColors[0].withOpacity(0.1),
          blurRadius: 10,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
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
              child: Icon(icon, color: Colors.black, size: 24),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
        _buildContactDetail(Icons.phone, phone),
        const SizedBox(height: 8),
        _buildContactDetail(Icons.email, email),
        const SizedBox(height: 8),
        _buildContactDetail(Icons.location_on, address),
      ],
    ),
  );
}

Widget _buildContactDetail(IconData icon, String text) {
  return Row(
    children: [
      Icon(icon, color: const Color.fromARGB(179, 0, 0, 0), size: 18),
      const SizedBox(width: 10),
      Expanded(
        child: Text(
          text,
          style: const TextStyle(fontSize: 14, color: Colors.black),
        ),
      ),
    ],
  );
}

Widget _buildTextField({
  required TextEditingController controller,
  required String label,
  required IconData icon,
  required bool isDark,
  TextInputType? keyboardType,
  int maxLines = 1,
  String? Function(String?)? validator,
}) {
  return TextFormField(
    controller: controller,
    keyboardType: keyboardType,
    maxLines: maxLines,
    validator: validator,
    style: const TextStyle(color: Colors.black, fontSize: 16),
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: Colors.green.withOpacity(0.7)),
      labelStyle: const TextStyle(color: Colors.white70),
      filled: true,
      fillColor: isDark
          ? Colors.black.withOpacity(0.3)
          : Colors.black.withOpacity(0.2),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(
          color: Colors.green.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: Colors.green, width: 2.0),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(
          color: Colors.green.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: Colors.red.withOpacity(0.7), width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: Colors.red, width: 2.0),
      ),
    ),
  );
}

Widget _buildDropdown({
  required String value,
  required String label,
  required IconData icon,
  required bool isDark,
  required List<DropdownMenuItem<String>> items,
  required ValueChanged<String?> onChanged,
}) {
  return DropdownButtonFormField<String>(
    value: value,
    icon: Icon(icon, color: Colors.green.withOpacity(0.7)),
    decoration: InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.black),
      filled: true,
      fillColor: isDark
          ? Colors.black.withOpacity(0.3)
          : Colors.white.withOpacity(0.2),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(
          color: Colors.green.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: Colors.green, width: 2.0),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(
          color: Colors.green.withOpacity(0.3),
          width: 1.5,
        ),
      ),
    ),
    items: items,
    onChanged: onChanged,
  );
}
