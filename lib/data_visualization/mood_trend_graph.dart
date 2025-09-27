import 'package:flutter/material.dart';
import 'package:mental/models/demo_state.dart';


class MoodTrendGraph extends StatelessWidget {
  final List<MoodEntry> moods;
  const MoodTrendGraph({super.key, required this.moods});

  int _getMoodValue(String mood) {
    switch (mood) {
      case 'Great':
        return 5;
      case 'Good':
        return 4;
      case 'Okay':
        return 3;
      case 'Low':
        return 2;
      case 'Down':
        return 1;
      default:
        return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final recentMoods = moods.where((m) => m.when.isAfter(DateTime.now().subtract(const Duration(days: 7)))).toList();
    if (recentMoods.isEmpty) {
      return const Card(
        child: SizedBox(
          height: 200,
          child: Center(child: Text('Track your mood to see trends here!')),
        ),
      );
    }

    final dataPoints = recentMoods.map((e) => _getMoodValue(e.label)).toList();
    
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Mood Trend', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
            SizedBox(
              height: 150,
              width: double.infinity,
              child: CustomPaint(
                painter: LineChartPainter(dataPoints),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LineChartPainter extends CustomPainter {
  final List<int> dataPoints;
  LineChartPainter(this.dataPoints);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.green
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final pointPaint = Paint()
      ..color = Colors.green[800]!
      ..style = PaintingStyle.fill;
      
    final backgroundPaint = Paint()
      // ignore: deprecated_member_use
      ..color = Colors.green.withOpacity(0.1)
      ..style = PaintingStyle.fill;

    if (dataPoints.isEmpty) return;

    final path = Path();
    final stepX = size.width / (dataPoints.length - 1);
    final scaleY = size.height / 5;

    path.moveTo(0, size.height - dataPoints[0] * scaleY);
    for (int i = 1; i < dataPoints.length; i++) {
      path.lineTo(i * stepX, size.height - dataPoints[i] * scaleY);
    }
    
    final filledPath = Path.from(path)
    ..lineTo(size.width, size.height)
    ..lineTo(0, size.height)
    ..close();

    canvas.drawPath(filledPath, backgroundPaint);
    canvas.drawPath(path, paint);

    for (int i = 0; i < dataPoints.length; i++) {
      canvas.drawCircle(Offset(i * stepX, size.height - dataPoints[i] * scaleY), 5, pointPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}