import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_application/Provider/theme_provider.dart';
import 'package:intl/intl.dart';

// Data models
class RainfallForecast {
  final double totalRainfall;
  final double averageRainfall;
  final double minRainfall;
  final double maxRainfall;
  final int rainyDays;

  RainfallForecast({
    required this.totalRainfall,
    required this.averageRainfall,
    required this.minRainfall,
    required this.maxRainfall,
    required this.rainyDays,
  });
}

class CropRecommendation {
  final String cropName;
  final double confidence;
  final String season;
  final Map<String, dynamic> requirements;
  final String description;

  CropRecommendation({
    required this.cropName,
    required this.confidence,
    required this.season,
    required this.requirements,
    required this.description,
  });

  factory CropRecommendation.fromJson(Map<String, dynamic> json) {
    return CropRecommendation(
      cropName: json['crop_name'] ?? '',
      confidence: (json['confidence'] ?? 0.0).toDouble(),
      season: json['season'] ?? '',
      requirements: json['requirements'] ?? {},
      description: json['description'] ?? '',
    );
  }
}

class CropRecommendationPage extends ConsumerStatefulWidget {
  const CropRecommendationPage({super.key});

  @override
  _CropRecommendationPageState createState() => _CropRecommendationPageState();
}

class _CropRecommendationPageState
    extends ConsumerState<CropRecommendationPage> {
  String? selectedDistrict;
  String? selectedDivision;
  bool isLoading = false;

  RainfallForecast? rainfallForecast;
  List<CropRecommendation> cropRecommendations = [];
  String errorMessage = '';

  final List<String> anuradhapuraDivisions = [
    "Anuradhapura",
    "Kekirawa",
    "Galnewa",
    "Mihiinthale",
    "Kahatagasdigiliya",
    "Mahawilachchiya",
    "Galenbindunuwewa",
    "Ipalogama",
    "Kabethigollewa",
    "Medawachchiya",
    "Nuwaragam Palatha Central",
    "Nuwaragam Palatha North",
    "Nachchaduwa",
    "Padaviya",
    "Thalawa",
    "Thirappane",
    "Rambewa",
    "Palugaswewa",
    "Rajanganaya",
    "Thambuttegama",
    "Palagala",
    "Horowpothana",
  ];

  final List<String> polonnaruwaDivisions = [
    "Higurakgoda",
    "Lankapura",
    "Medirigiriya",
    "Thamankaduwa",
    "Welikanda",
    "Elahera",
    "Dimbulagala",
  ];

  Future<void> getCropRecommendation() async {
    if (selectedDistrict == null || selectedDivision == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select both district and division."),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = '';
      rainfallForecast = null;
      cropRecommendations.clear();
    });

    try {
      // First, get rainfall prediction
      await _getRainfallPrediction();

      // Then, get crop recommendations
      await _getCropRecommendations();
    } catch (e) {
      setState(() {
        errorMessage = 'Error getting recommendations: $e';
      });
      print('Exception: $e');
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _getRainfallPrediction() async {
    var url =
        'http://192.168.8.180:5000/predict'; // 'http://192.168.8.180:5000/predict';
    var requestData = {
      'district': selectedDistrict!.toLowerCase(),
      'division': selectedDivision!,
      'model_type': 'xgboost',
      'days': 90,
      'weather_data': {
        'Avg. Temparature (°C)': 28.0,
        'Max temperature': 32.0,
        'Min temperature': 24.0,
        'Relative humidity (%)': 75.0,
        'Surface pressure (kPa)': 101.3,
        'Wind speed at 10m (m/s)': 5.0,
        'Surface soil wetness': 30.0,
      },
    };

    print('Getting rainfall prediction...');

    var response = await http
        .post(
          Uri.parse(url),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
          body: json.encode(requestData),
        )
        .timeout(Duration(seconds: 30));

    if (response.statusCode == 200) {
      var result = json.decode(response.body);

      if (result['success'] == true && result['predictions'] != null) {
        List<dynamic> predictions = result['predictions'];
        List<double> rainfallValues = predictions
            .map<double>((p) => (p['predicted_rainfall'] ?? 0.0).toDouble())
            .toList();

        if (rainfallValues.isNotEmpty) {
          double total = rainfallValues.reduce((a, b) => a + b);
          double average = total / rainfallValues.length;
          double min = rainfallValues.reduce((a, b) => a < b ? a : b);
          double max = rainfallValues.reduce((a, b) => a > b ? a : b);
          int rainyDays = rainfallValues.where((r) => r > 1.0).length;

          setState(() {
            rainfallForecast = RainfallForecast(
              totalRainfall: total,
              averageRainfall: average,
              minRainfall: min,
              maxRainfall: max,
              rainyDays: rainyDays,
            );
          });
        }
      } else {
        throw Exception('Failed to get rainfall prediction');
      }
    } else {
      throw Exception('Rainfall prediction API error: ${response.statusCode}');
    }
  }

  Future<void> _getCropRecommendations() async {
    if (rainfallForecast == null) {
      throw Exception('No rainfall data available for crop recommendation');
    }

    var url =
        'http://192.168.8.180:5001/recommend_crops'; // Different port for crop recommendation API
    var requestData = {
      'district': selectedDistrict!.toLowerCase(),
      'division': selectedDivision!,
      'rainfall_forecast': {
        'total_rainfall': rainfallForecast!.totalRainfall,
        'average_rainfall': rainfallForecast!.averageRainfall,
        'min_rainfall': rainfallForecast!.minRainfall,
        'max_rainfall': rainfallForecast!.maxRainfall,
        'rainy_days': rainfallForecast!.rainyDays,
      },
      'environmental_conditions': {
        'N': 20.0, // Nitrogen - you can modify these based on your dataset
        'P': 85.0, // Phosphorous
        'K': 40.0, // Potassium
        'temperature': 28.0,
        'humidity': 75.0,
        'ph': 6.5,
      },
    };

    print('Getting crop recommendations...');

    var response = await http
        .post(
          Uri.parse(url),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
          body: json.encode(requestData),
        )
        .timeout(Duration(seconds: 30));

    if (response.statusCode == 200) {
      var result = json.decode(response.body);

      if (result['success'] == true && result['recommendations'] != null) {
        List<CropRecommendation> recommendations = [];
        for (var crop in result['recommendations']) {
          recommendations.add(CropRecommendation.fromJson(crop));
        }

        setState(() {
          cropRecommendations = recommendations;
        });
      } else {
        throw Exception(
          result['error'] ?? 'Failed to get crop recommendations',
        );
      }
    } else {
      throw Exception('Crop recommendation API error: ${response.statusCode}');
    }
  }

  Color _getRainfallRangeColor(double rainfall) {
    if (rainfall < 100) return Colors.red;
    if (rainfall < 200) return Colors.orange;
    if (rainfall < 400) return Colors.green;
    if (rainfall < 600) return Colors.blue;
    return Colors.indigo;
  }

  String _getRainfallRangeDescription(double totalRainfall) {
    if (totalRainfall < 100) return "Very Low - Drought conditions";
    if (totalRainfall < 200) return "Low - Limited crop options";
    if (totalRainfall < 400) return "Moderate - Good for most crops";
    if (totalRainfall < 600) return "High - Excellent growing conditions";
    return "Very High - Abundant water";
  }

  Widget _buildSelectionCard(bool isDark) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.agriculture, color: Colors.green),
                SizedBox(width: 8),
                Text(
                  "Crop Recommendation",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // District Selection
            DropdownButtonFormField<String>(
              value: selectedDistrict,
              decoration: InputDecoration(
                labelText: 'District',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_city),
              ),
              items: ["Anuradhapura", "Polonnaruwa"]
                  .map(
                    (district) => DropdownMenuItem(
                      value: district,
                      child: Text(district),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedDistrict = value;
                  selectedDivision = null;
                });
              },
            ),
            const SizedBox(height: 16),

            // Division Selection
            DropdownButtonFormField<String>(
              value: selectedDivision,
              decoration: InputDecoration(
                labelText: 'Division',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on),
              ),
              items: selectedDistrict == "Anuradhapura"
                  ? anuradhapuraDivisions
                        .map(
                          (division) => DropdownMenuItem(
                            value: division,
                            child: Text(division),
                          ),
                        )
                        .toList()
                  : selectedDistrict == "Polonnaruwa"
                  ? polonnaruwaDivisions
                        .map(
                          (division) => DropdownMenuItem(
                            value: division,
                            child: Text(division),
                          ),
                        )
                        .toList()
                  : [],
              onChanged: selectedDistrict == null
                  ? null
                  : (value) {
                      setState(() {
                        selectedDivision = value;
                      });
                    },
            ),
            const SizedBox(height: 20),

            // Get Recommendation Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: isLoading ? null : getCropRecommendation,
                icon: isLoading
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      )
                    : Icon(Icons.eco),
                label: Text(
                  isLoading ? "Analyzing..." : "Get Crop Recommendations",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark ? Colors.green[600] : Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultsSection(bool isDark) {
    if (errorMessage.isNotEmpty) {
      return Card(
        color: Colors.red[50],
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.error, color: Colors.red),
                  SizedBox(width: 8),
                  Text(
                    'Error',
                    style: TextStyle(
                      color: Colors.red[700],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Text(errorMessage, style: TextStyle(color: Colors.red[700])),
              SizedBox(height: 8),
              Text(
                'Troubleshooting:\n• Check if both servers are running\n• Rainfall API: 192.168.8.180:5000\n• Crop API: 192.168.8.180:5001',
                style: TextStyle(
                  color: Colors.red[600],
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (rainfallForecast == null) {
      return Container();
    }

    return Column(
      children: [
        // Rainfall Forecast Card
        _buildRainfallForecastCard(isDark),

        SizedBox(height: 16),

        // Crop Recommendations
        if (cropRecommendations.isNotEmpty)
          _buildCropRecommendationsCard(isDark),
      ],
    );
  }

  Widget _buildRainfallForecastCard(bool isDark) {
    if (rainfallForecast == null) return Container();

    final forecast = rainfallForecast!;
    final color = _getRainfallRangeColor(forecast.totalRainfall);

    return Card(
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.water_drop, color: color),
                SizedBox(width: 8),
                Text(
                  '3-Month Rainfall Forecast',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),

            // Total Rainfall Display
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [color.withOpacity(0.1), color.withOpacity(0.2)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: color.withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  Text(
                    '${forecast.totalRainfall.toStringAsFixed(0)}mm',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  Text(
                    'Total Expected Rainfall',
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                  SizedBox(height: 8),
                  Text(
                    _getRainfallRangeDescription(forecast.totalRainfall),
                    style: TextStyle(
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                      color: color,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            SizedBox(height: 16),

            // Rainfall Details
            Row(
              children: [
                Expanded(
                  child: _buildRainfallDetailCard(
                    'Daily Average',
                    '${forecast.averageRainfall.toStringAsFixed(1)}mm',
                    Icons.timeline,
                    Colors.blue,
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: _buildRainfallDetailCard(
                    'Maximum',
                    '${forecast.maxRainfall.toStringAsFixed(1)}mm',
                    Icons.arrow_upward,
                    Colors.orange,
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: _buildRainfallDetailCard(
                    'Rainy Days',
                    '${forecast.rainyDays}',
                    Icons.cloud,
                    Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRainfallDetailCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            title,
            style: TextStyle(fontSize: 10, color: Colors.grey[600]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildCropRecommendationsCard(bool isDark) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.eco, color: Colors.green),
                SizedBox(width: 8),
                Text(
                  'Recommended Crops',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),

            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: cropRecommendations.length,
              itemBuilder: (context, index) {
                final crop = cropRecommendations[index];
                return _buildCropCard(crop, isDark);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCropCard(CropRecommendation crop, bool isDark) {
    final confidenceColor = crop.confidence > 0.8
        ? Colors.green
        : crop.confidence > 0.6
        ? Colors.orange
        : Colors.red;

    return Card(
      margin: EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: confidenceColor.withOpacity(0.2),
          child: Icon(Icons.agriculture, color: confidenceColor),
        ),
        title: Text(
          crop.cropName,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Season: ${crop.season}'),
            SizedBox(height: 4),
            Row(
              children: [
                Text('Confidence: '),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: confidenceColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${(crop.confidence * 100).toStringAsFixed(1)}%',
                    style: TextStyle(
                      color: confidenceColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        trailing: Icon(
          crop.confidence > 0.8
              ? Icons.check_circle
              : crop.confidence > 0.6
              ? Icons.help_outline
              : Icons.warning,
          color: confidenceColor,
        ),
        onTap: () {
          _showCropDetails(crop);
        },
      ),
    );
  }

  void _showCropDetails(CropRecommendation crop) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              Icon(Icons.eco, color: Colors.green),
              SizedBox(width: 8),
              Expanded(child: Text(crop.cropName)),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Confidence: ${(crop.confidence * 100).toStringAsFixed(1)}%',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12),
                Text(
                  'Description:',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 8),
                Text(crop.description, style: TextStyle(fontSize: 14)),
                SizedBox(height: 16),
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.green.withOpacity(0.3)),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info, color: Colors.green, size: 20),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Recommendation based on predicted rainfall, temperature, and humidity conditions.',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.green[700],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeNotifierProvider);
    final isDark = themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Crop Recommendation",
          style: TextStyle(color: Theme.of(context).colorScheme.secondary),
        ),
        backgroundColor: isDark ? Colors.black : Colors.green[600],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Selection Card
            _buildSelectionCard(isDark),

            const SizedBox(height: 16),

            // Location Info (if selected)
            if (selectedDistrict != null && selectedDivision != null)
              Card(
                color: isDark ? Colors.grey[850] : Colors.green[50],
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Icon(Icons.place, color: Colors.green),
                      SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Selected Location',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                            Text(
                              '$selectedDivision, $selectedDistrict',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: isDark
                                    ? Colors.white
                                    : Colors.green[700],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'AI Powered',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            const SizedBox(height: 16),

            // Results Section
            _buildResultsSection(isDark),
          ],
        ),
      ),
    );
  }
}
