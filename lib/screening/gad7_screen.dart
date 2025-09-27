import 'package:flutter/material.dart';
import 'package:mental/models/demo_state.dart';
// import 'package:mental/models/screening_result.dart';

class Gad7Screen extends StatefulWidget {
  final DemoState state;
  const Gad7Screen({super.key, required this.state});
  @override
  State<Gad7Screen> createState() => _Gad7ScreenState();
}

class _Gad7ScreenState extends State<Gad7Screen> {
  final answers = List<int>.filled(7, 0);
  int currentQuestionIndex = 0;

  final items = const [
    'Feeling nervous, anxious, or on edge',
    'Not being able to stop or control worrying',
    'Worrying too much about different things',
    'Trouble relaxing',
    'Being so restless that it is hard to sit still',
    'Becoming easily annoyed or irritable',
    'Feeling afraid as if something awful might happen',
  ];

  void _nextQuestion() {
    if (currentQuestionIndex < items.length - 1) {
      setState(() => currentQuestionIndex++);
    } else {
      _finishTest();
    }
  }

  void _finishTest() {
    final score = answers.fold<int>(0, (a, b) => a + b);
    final severity = _gadSeverity(score);
    widget.state.screenings.add(ScreeningResult(tool: 'GAD‑7', score: score, severity: severity, time: DateTime.now()));
    _showResultScreen(context, 'GAD‑7', score, severity);
  }

  String _gadSeverity(int s) {
    if (s <= 4) return 'Minimal';
    if (s <= 9) return 'Mild';
    if (s <= 14) return 'Moderate';
    return 'Severe';
  }

  void _showResultScreen(BuildContext context, String tool, int score, String sev) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle_outline, color: Colors.green, size: 60),
              const SizedBox(height: 16),
              Text(
                'Your Result: $tool',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text('Score: $score', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('Severity: $sev', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: _getColorForSeverity(sev))),
              const SizedBox(height: 24),
              Text(
                _getMessageForSeverity(sev),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Pop the dialog
                  Navigator.of(context).pop(); // Pop the test screen
                },
                child: const Text('OK'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getColorForSeverity(String severity) {
    switch (severity) {
      case 'Minimal':
        return Colors.green;
      case 'Mild':
        return Colors.orange;
      case 'Moderate':
        return Colors.deepOrange;
      case 'Severe':
        return Colors.red;
      default:
        return Colors.black;
    }
  }

  String _getMessageForSeverity(String severity) {
    switch (severity) {
      case 'Minimal':
        return 'It seems like your anxiety levels are minimal. Keep up with your self-care practices!';
      case 'Mild':
        return 'You have mild anxiety. It\'s a good idea to practice some mindfulness and breathing exercises.';
      case 'Moderate':
        return 'Your score indicates moderate anxiety. Consider talking to a counselor or exploring more resources.';
      case 'Severe':
        return 'This suggests severe anxiety. Please consider reaching out to a mental health professional for support.';
      default:
        return 'This is not a diagnosis. If you are concerned, please seek professional help.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GAD‑7 Test'),
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            LinearProgressIndicator(
              value: (currentQuestionIndex + 1) / items.length,
              backgroundColor: Colors.grey[200],
              color: Colors.blue,
            ),
            const SizedBox(height: 16),
            Text(
              'Question ${currentQuestionIndex + 1} of ${items.length}',
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: Center(
                child: Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          items[currentQuestionIndex],
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 24),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          alignment: WrapAlignment.center,
                          children: List.generate(4, (v) {
                            return ChoiceChip(
                              label: Text(v.toString(), style: const TextStyle(fontWeight: FontWeight.bold)),
                              selected: answers[currentQuestionIndex] == v,
                              onSelected: (_) => setState(() => answers[currentQuestionIndex] = v),
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () {
                _nextQuestion();
              },
              child: Text(currentQuestionIndex < items.length - 1 ? 'Next' : 'See Result'),
            ),
          ],
        ),
      ),
    );
  }
}
