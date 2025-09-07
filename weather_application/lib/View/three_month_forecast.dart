import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_application/Provider/theme_provider.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';

// Data models
class RainfallPrediction {
  final String date;
  final double predictedRainfall;

  RainfallPrediction({required this.date, required this.predictedRainfall});

  factory RainfallPrediction.fromJson(Map<String, dynamic> json) {
    return RainfallPrediction(
      date: json['date'],
      predictedRainfall: (json['predicted_rainfall'] ?? 0.0).toDouble(),
    );
  }
}

class MonthlySummary {
  final String month;
  final double totalRainfall;
  final double averageDaily;
  final double maxDaily;
  final int rainyDays;

  MonthlySummary({
    required this.month,
    required this.totalRainfall,
    required this.averageDaily,
    required this.maxDaily,
    required this.rainyDays,
  });

  factory MonthlySummary.fromJson(String month, Map<String, dynamic> json) {
    return MonthlySummary(
      month: month,
      totalRainfall: (json['total_rainfall'] ?? 0.0).toDouble(),
      averageDaily: (json['average_daily'] ?? 0.0).toDouble(),
      maxDaily: (json['max_daily'] ?? 0.0).toDouble(),
      rainyDays: json['rainy_days'] ?? 0,
    );
  }
}

class ThreeMonthForecast extends ConsumerStatefulWidget {
  const ThreeMonthForecast({super.key});

  @override
  _ThreeMonthForecastState createState() => _ThreeMonthForecastState();
}

class _ThreeMonthForecastState extends ConsumerState<ThreeMonthForecast> {
  String? selectedDistrict;
  String? selectedDivision;
  bool isLoading = false;

  List<RainfallPrediction> predictions = [];
  List<MonthlySummary> monthlySummaries = [];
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

  Future<void> getRainfallPrediction() async {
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
      predictions.clear();
      monthlySummaries.clear();
    });

    try {
      var url = 'http://192.168.8.180:5000/predict';
      var requestData = {
        'district': selectedDistrict!.toLowerCase(),
        'division': selectedDivision!,
        'model_type': 'xgboost',
        'days': 90,
        'weather_data': {
          // Fixed feature names to match training data
          'Avg. Temparature (°C)':
              28.0, // Note: keeping typo as in training data
          'Max temperature': 32.0,
          'Min temperature': 24.0,
          'Relative humidity (%)': 75.0,
          'Surface pressure (kPa)': 101.3,
          'Wind speed at 10m (m/s)': 5.0,
          'Surface soil wetness': 30.0,
        },
      };

      print('Sending request to: $url');
      print('Request data: ${json.encode(requestData)}');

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

      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        var result = json.decode(response.body);

        if (result['success'] == true) {
          // Parse predictions
          List<RainfallPrediction> parsedPredictions = [];
          if (result['predictions'] != null) {
            for (var p in result['predictions']) {
              try {
                parsedPredictions.add(RainfallPrediction.fromJson(p));
              } catch (e) {
                print('Error parsing prediction: $e');
              }
            }
          }

          // Parse monthly summaries
          List<MonthlySummary> parsedSummaries = [];
          if (result['monthly_summary'] != null) {
            var monthlyData = result['monthly_summary'] as Map<String, dynamic>;
            for (var entry in monthlyData.entries) {
              try {
                parsedSummaries.add(
                  MonthlySummary.fromJson(entry.key, entry.value),
                );
              } catch (e) {
                print('Error parsing monthly summary: $e');
              }
            }
          }

          setState(() {
            predictions = parsedPredictions;
            monthlySummaries = parsedSummaries;
          });

          if (predictions.isEmpty) {
            setState(() {
              errorMessage = 'No predictions received from server';
            });
          }
        } else {
          setState(() {
            errorMessage = result['error'] ?? 'Unknown error occurred';
          });
        }
      } else {
        setState(() {
          errorMessage =
              'Server error: ${response.statusCode}\n${response.body}';
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Network error: $e';
      });
      print('Exception: $e');
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Color _getRainfallColor(double rainfall) {
    if (rainfall < 1) return Colors.grey[400]!;
    if (rainfall < 5) return Colors.lightBlue;
    if (rainfall < 10) return Colors.blue;
    if (rainfall < 20) return Colors.orange;
    return Colors.red;
  }

  Widget _buildSelectionCard(bool isDark) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Select Location",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.secondary,
              ),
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

            // Predict Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: isLoading ? null : getRainfallPrediction,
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
                    : Icon(Icons.cloud_queue),
                label: Text(
                  isLoading ? "Predicting..." : "Get 3-Month Forecast",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark ? Colors.blueAccent : Colors.green,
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
                'Troubleshooting:\n• Check if the server is running\n• Verify the IP address (192.168.8.180)\n• Ensure models are loaded',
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

    if (predictions.isEmpty) {
      return Container();
    }

    return Column(
      children: [
        // Summary Cards
        Row(
          children: [
            Expanded(
              child: _buildSummaryCard(
                'Total Days',
                '${predictions.length}',
                Icons.calendar_today,
                Colors.blue,
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: _buildSummaryCard(
                'Avg Rainfall',
                '${(predictions.map((p) => p.predictedRainfall).reduce((a, b) => a + b) / predictions.length).toStringAsFixed(1)}mm',
                Icons.water_drop,
                Colors.lightBlue,
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: _buildSummaryCard(
                'Rainy Days',
                '${predictions.where((p) => p.predictedRainfall > 1).length}',
                Icons.cloud_queue,
                Colors.grey,
              ),
            ),
          ],
        ),

        SizedBox(height: 16),

        // Tabbed Results
        SizedBox(
          height: 400,
          child: DefaultTabController(
            length: 3,
            child: Column(
              children: [
                TabBar(
                  labelColor: isDark ? Colors.white : Colors.blue[700],
                  unselectedLabelColor: Colors.grey,
                  indicatorColor: isDark ? Colors.blueAccent : Colors.green,
                  tabs: [
                    Tab(icon: Icon(Icons.bar_chart), text: 'Monthly Summary'),
                    Tab(icon: Icon(Icons.list), text: 'Daily Forecast'),
                    Tab(icon: Icon(Icons.show_chart), text: 'Chart'),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      _buildMonthlySummaryTab(),
                      _buildDailyForecastTab(),
                      _buildChartTab(isDark),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              title,
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthlySummaryTab() {
    if (monthlySummaries.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.info_outline, size: 48, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'No monthly summary available',
              style: TextStyle(color: Colors.grey[600]),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(8),
      itemCount: monthlySummaries.length,
      itemBuilder: (context, index) {
        final summary = monthlySummaries[index];

        // Parse month for display
        DateTime monthDate;
        try {
          monthDate = DateTime.parse('${summary.month}-01');
        } catch (e) {
          monthDate = DateTime.now().add(Duration(days: 30 * index));
        }

        return Card(
          margin: EdgeInsets.symmetric(vertical: 4),
          child: ExpansionTile(
            leading: CircleAvatar(
              backgroundColor: _getRainfallColor(summary.totalRainfall / 30),
              child: Text(
                '${index + 1}',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            title: Text(
              DateFormat('MMMM yyyy').format(monthDate),
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              'Total: ${summary.totalRainfall.toStringAsFixed(1)}mm',
            ),
            children: [
              Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildDetailRow(
                      'Total Rainfall',
                      '${summary.totalRainfall.toStringAsFixed(1)}mm',
                      Icons.water_drop,
                    ),
                    _buildDetailRow(
                      'Daily Average',
                      '${summary.averageDaily.toStringAsFixed(1)}mm',
                      Icons.timeline,
                    ),
                    _buildDetailRow(
                      'Maximum Day',
                      '${summary.maxDaily.toStringAsFixed(1)}mm',
                      Icons.arrow_upward,
                    ),
                    _buildDetailRow(
                      'Rainy Days',
                      '${summary.rainyDays} days',
                      Icons.cloud,
                    ),
                    _buildDetailRow(
                      'Dry Days',
                      '${30 - summary.rainyDays} days',
                      Icons.wb_sunny,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value, IconData icon) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          SizedBox(width: 8),
          Text(label, style: TextStyle(color: Colors.grey[600])),
          Spacer(),
          Text(value, style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildDailyForecastTab() {
    if (predictions.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cloud_off, size: 48, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'No predictions available',
              style: TextStyle(color: Colors.grey[600]),
            ),
            SizedBox(height: 8),
            Text(
              'Select location and click "Get 3-Month Forecast"',
              style: TextStyle(color: Colors.grey[500], fontSize: 12),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(8),
      itemCount: predictions.length,
      itemBuilder: (context, index) {
        final prediction = predictions[index];
        DateTime date;

        try {
          date = DateTime.parse(prediction.date);
        } catch (e) {
          date = DateTime.now().add(Duration(days: index));
        }

        final rainfall = prediction.predictedRainfall;

        return Card(
          margin: EdgeInsets.symmetric(vertical: 2),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: _getRainfallColor(rainfall),
              child: Text(
                '${index + 1}',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
            title: Text(
              DateFormat('EEE, MMM dd').format(date),
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            subtitle: Text(
              DateFormat('yyyy').format(date),
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${rainfall.toStringAsFixed(1)}mm',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: _getRainfallColor(rainfall),
                  ),
                ),
                Text(
                  _getRainfallCategory(rainfall),
                  style: TextStyle(fontSize: 10, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildChartTab(bool isDark) {
    if (predictions.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.show_chart, size: 48, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'No chart data available',
              style: TextStyle(color: Colors.grey[600]),
            ),
            SizedBox(height: 8),
            Text(
              'Select location and click "Get 3-Month Forecast"',
              style: TextStyle(color: Colors.grey[500], fontSize: 12),
            ),
          ],
        ),
      );
    }

    // Prepare chart data
    List<FlSpot> chartData = predictions
        .asMap()
        .entries
        .map(
          (entry) => FlSpot(
            entry.key.toDouble() + 1, // Day number (1-90)
            entry.value.predictedRainfall,
          ),
        )
        .toList();

    double maxRainfall = predictions
        .map((p) => p.predictedRainfall)
        .reduce((a, b) => a > b ? a : b);

    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Text(
            'Rainfall Prediction Chart',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.blue[700],
            ),
          ),
          SizedBox(height: 16),
          Expanded(
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: true,
                  horizontalInterval: maxRainfall > 20 ? 5 : 2,
                  verticalInterval: 10,
                  getDrawingHorizontalLine: (value) {
                    return FlLine(
                      color: Colors.grey.withOpacity(0.3),
                      strokeWidth: 1,
                    );
                  },
                  getDrawingVerticalLine: (value) {
                    return FlLine(
                      color: Colors.grey.withOpacity(0.3),
                      strokeWidth: 1,
                    );
                  },
                ),
                titlesData: FlTitlesData(
                  show: true,
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    axisNameWidget: Text(
                      'Days',
                      style: TextStyle(
                        color: isDark ? Colors.white : Colors.black87,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      interval: 15,
                      getTitlesWidget: (value, meta) {
                        return SideTitleWidget(
                          axisSide: meta.axisSide,
                          child: Text(
                            value.toInt().toString(),
                            style: TextStyle(
                              color: isDark ? Colors.white70 : Colors.black54,
                              fontSize: 12,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    axisNameWidget: Text(
                      'Rainfall (mm)',
                      style: TextStyle(
                        color: isDark ? Colors.white : Colors.black87,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: maxRainfall > 20 ? 5 : 2,
                      reservedSize: 42,
                      getTitlesWidget: (value, meta) {
                        return SideTitleWidget(
                          axisSide: meta.axisSide,
                          child: Text(
                            value.toInt().toString(),
                            style: TextStyle(
                              color: isDark ? Colors.white70 : Colors.black54,
                              fontSize: 12,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border.all(
                    color: isDark ? Colors.white24 : Colors.black26,
                  ),
                ),
                minX: 1,
                maxX: predictions.length.toDouble(),
                minY: 0,
                maxY: (maxRainfall * 1.1).ceilToDouble(),
                lineBarsData: [
                  LineChartBarData(
                    spots: chartData,
                    isCurved: true,
                    gradient: LinearGradient(
                      colors: [
                        Colors.blue.withOpacity(0.8),
                        Colors.lightBlue.withOpacity(0.8),
                      ],
                    ),
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: FlDotData(
                      show:
                          predictions.length <=
                          30, // Show dots only for smaller datasets
                      getDotPainter: (spot, percent, barData, index) {
                        return FlDotCirclePainter(
                          radius: 2,
                          color: Colors.blue,
                          strokeWidth: 1,
                          strokeColor: Colors.white,
                        );
                      },
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.blue.withOpacity(0.2),
                          Colors.blue.withOpacity(0.1),
                        ],
                      ),
                    ),
                  ),
                ],
                lineTouchData: LineTouchData(
                  enabled: true,
                  touchTooltipData: LineTouchTooltipData(
                    tooltipBgColor: isDark
                        ? (Colors.grey[800] ?? Colors.black)
                        : Colors.white,
                    tooltipRoundedRadius: 8,
                    tooltipPadding: EdgeInsets.all(8),
                    getTooltipItems: (List<LineBarSpot> touchedBarSpots) {
                      return touchedBarSpots.map((barSpot) {
                        final dayIndex = barSpot.x.toInt() - 1;
                        final rainfall = barSpot.y;

                        return LineTooltipItem(
                          'Day ${barSpot.x.toInt()}\n${rainfall.toStringAsFixed(1)}mm',
                          TextStyle(
                            color: isDark ? Colors.white : Colors.black87,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        );
                      }).toList();
                    },
                  ),
                  touchCallback:
                      (FlTouchEvent event, LineTouchResponse? touchResponse) {},
                  handleBuiltInTouches: true,
                ),
              ),
            ),
          ),
          SizedBox(height: 16),
          // Chart legend
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 16,
                height: 3,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              SizedBox(width: 8),
              Text(
                'Predicted Rainfall',
                style: TextStyle(
                  color: isDark ? Colors.white70 : Colors.black54,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getRainfallCategory(double rainfall) {
    if (rainfall < 1) return 'No Rain';
    if (rainfall < 5) return 'Light';
    if (rainfall < 10) return 'Moderate';
    if (rainfall < 20) return 'Heavy';
    return 'Very Heavy';
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeNotifierProvider);
    final isDark = themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "3-Month Rainfall Forecast",
          style: TextStyle(color: Theme.of(context).colorScheme.secondary),
        ),
        backgroundColor: isDark ? Colors.black : Colors.blueAccent,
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
                color: isDark ? Colors.grey[850] : Colors.blue[50],
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Icon(Icons.place, color: Colors.blue),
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
                                color: isDark ? Colors.white : Colors.blue[700],
                              ),
                            ),
                          ],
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
