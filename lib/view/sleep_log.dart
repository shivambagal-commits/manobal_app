import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart'; // Import the chart library

class SleepLogPage extends StatefulWidget {
  const SleepLogPage({super.key});

  @override
  State<SleepLogPage> createState() => _SleepLogPageState();
}

class _SleepLogPageState extends State<SleepLogPage> {
  // A list to store sleep log data
  final List<Map<String, dynamic>> _sleepLogs = [
    // Initial dummy data to make the graph visible on first run
    {'date': DateTime(2025, 9, 18), 'hours': 7.5, 'quality': 4},
    {'date': DateTime(2025, 9, 19), 'hours': 8.0, 'quality': 5},
    {'date': DateTime(2025, 9, 20), 'hours': 6.5, 'quality': 3},
    {'date': DateTime(2025, 9, 21), 'hours': 7.0, 'quality': 4},
    {'date': DateTime(2025, 9, 22), 'hours': 8.5, 'quality': 5},
    {'date': DateTime(2025, 9, 23), 'hours': 7.2, 'quality': 4},
    {'date': DateTime(2025, 9, 24), 'hours': 6.8, 'quality': 3},
  ];

  TimeOfDay _bedTime = TimeOfDay.now();
  TimeOfDay _wakeTime = TimeOfDay.now();
  int _sleepQuality = 3;

  Future<void> _selectTime(BuildContext context, bool isBedTime) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: isBedTime ? _bedTime : _wakeTime,
    );
    if (picked != null) {
      setState(() {
        if (isBedTime) {
          _bedTime = picked;
        } else {
          _wakeTime = picked;
        }
      });
    }
  }

  // Calculates sleep duration in hours as a double for the graph
  double _calculateSleepDurationInHours() {
    final now = DateTime.now();
    final bedDateTime = DateTime(now.year, now.month, now.day, _bedTime.hour, _bedTime.minute);
    
    DateTime wakeDateTime = DateTime(now.year, now.month, now.day, _wakeTime.hour, _wakeTime.minute);
    if (wakeDateTime.isBefore(bedDateTime)) {
      wakeDateTime = wakeDateTime.add(const Duration(days: 1));
    }

    final duration = wakeDateTime.difference(bedDateTime);
    return duration.inMinutes / 60.0;
  }

  // Calculates sleep duration as a formatted string for display
  String _calculateSleepDurationFormatted() {
    final now = DateTime.now();
    final bedDateTime = DateTime(now.year, now.month, now.day, _bedTime.hour, _bedTime.minute);
    
    DateTime wakeDateTime = DateTime(now.year, now.month, now.day, _wakeTime.hour, _wakeTime.minute);
    if (wakeDateTime.isBefore(bedDateTime)) {
      wakeDateTime = wakeDateTime.add(const Duration(days: 1));
    }

    final duration = wakeDateTime.difference(bedDateTime);
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);

    return '$hours hours, $minutes minutes';
  }

  void _saveSleepLog() {
    final now = DateTime.now();
    final newLog = {
      'date': DateTime(now.year, now.month, now.day),
      'hours': _calculateSleepDurationInHours(),
      'quality': _sleepQuality,
    };
    
    setState(() {
      // Remove a previous log for the same day if it exists
      _sleepLogs.removeWhere((log) => log['date'] == newLog['date']);
      // Add the new log
      _sleepLogs.add(newLog);
      _sleepLogs.sort((a, b) => a['date'].compareTo(b['date'])); // Keep it sorted
    });
  }

  void _showSleepSavedSnackbar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sleep for today has been logged! You slept for ${_calculateSleepDurationFormatted()}.'),
        backgroundColor: Colors.green[700],
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Log Your Sleep', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.green[600]!, Colors.teal[900]!],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green[50]!, Colors.green[100]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Record your sleep details to track your sleep health over time. 🌙',
                style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic, color: Colors.black54),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              _buildTimeSelector(
                context: context,
                title: 'Bedtime',
                time: _bedTime,
                icon: Icons.bedtime,
                onTap: () => _selectTime(context, true),
              ),
              const SizedBox(height: 16),
              _buildTimeSelector(
                context: context,
                title: 'Wake-up Time',
                time: _wakeTime,
                icon: Icons.wb_sunny,
                onTap: () => _selectTime(context, false),
              ),
              const SizedBox(height: 24),
              _buildQualitySelector(),
              const SizedBox(height: 32),
              _buildSleepGraph(), // The new graph widget
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  _saveSleepLog();
                  _showSleepSavedSnackbar(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green[700],
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text('Save Sleep Log', style: TextStyle(fontSize: 18)),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimeSelector({
    required BuildContext context,
    required String title,
    required TimeOfDay time,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.8),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.green[200]!),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.green[700], size: 28),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 16, color: Colors.black54),
                ),
                Text(
                  time.format(context),
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const Spacer(),
            const Icon(Icons.edit, color: Colors.black45),
          ],
        ),
      ),
    );
  }

  Widget _buildQualitySelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text(
          'Sleep Quality',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildQualityIcon(1, 'Poor', Icons.sentiment_very_dissatisfied, Colors.red),
            _buildQualityIcon(2, 'Fair', Icons.sentiment_dissatisfied, Colors.orange),
            _buildQualityIcon(3, 'Average', Icons.sentiment_neutral, Colors.amber),
            _buildQualityIcon(4, 'Good', Icons.sentiment_satisfied, Colors.lightGreen),
            _buildQualityIcon(5, 'Excellent', Icons.sentiment_very_satisfied, Colors.green),
          ],
        ),
      ],
    );
  }

  Widget _buildQualityIcon(int value, String label, IconData icon, Color color) {
    return Column(
      children: [
        IconButton(
          onPressed: () {
            setState(() {
              _sleepQuality = value;
            });
          },
          icon: Icon(
            icon,
            size: 40,
            color: _sleepQuality == value ? color : Colors.grey[400],
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: _sleepQuality == value ? color : Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildSleepGraph() {
    final recentLogs = _sleepLogs.sublist(
      _sleepLogs.length > 7 ? _sleepLogs.length - 7 : 0,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Past 7 Days of Sleep',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 200,
          child: BarChart(
            BarChartData(
              alignment: BarChartAlignment.spaceAround,
              maxY: 12, // Max hours on Y-axis
              barGroups: recentLogs.asMap().entries.map((entry) {
                int index = entry.key;
                final log = entry.value;
                final hours = log['hours'] as double;
                return BarChartGroupData(
                  x: index,
                  barRods: [
                    BarChartRodData(
                      toY: hours,
                      color: Colors.green[400],
                      width: 16,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(6),
                        topRight: Radius.circular(6),
                      ),
                    ),
                  ],
                );
              }).toList(),
              titlesData: FlTitlesData(
                show: true,
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      final logIndex = value.toInt();
                      if (logIndex >= 0 && logIndex < recentLogs.length) {
                        final date = recentLogs[logIndex]['date'] as DateTime;
                        return Text(
                          '${date.day}',
                          style: const TextStyle(color: Colors.black, fontSize: 10),
                        );
                      }
                      return const Text('');
                    },
                  ),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      return Text(
                        value.toInt().toString(),
                        style: const TextStyle(color: Colors.black, fontSize: 10),
                      );
                    },
                    reservedSize: 28,
                  ),
                ),
                topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              borderData: FlBorderData(
                show: false,
              ),
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                horizontalInterval: 2, // Grid lines every 2 hours
              ),
            ),
          ),
        ),
      ],
    );
  }
}