import 'package:flutter/material.dart';
import 'package:mental/models/demo_state.dart';
// import 'package:mental/models/screening_result.dart';

class Phq9Screen extends StatefulWidget {
  final DemoState state;
  const Phq9Screen({super.key, required this.state});

  @override
  State<Phq9Screen> createState() => _Phq9ScreenState();
}

class _Phq9ScreenState extends State<Phq9Screen> {
  final answers = List<int>.filled(9, 0);
  int currentQuestionIndex = 0;

  final items = const [
    'Little interest or pleasure in doing things',
    'Feeling down, depressed, or hopeless',
    'Trouble falling or staying asleep, or sleeping too much',
    'Feeling tired or having little energy',
    'Poor appetite or overeating',
    'Feeling bad about yourself—or that you are a failure or have let yourself or your family down',
    'Trouble concentrating on things, such as reading the newspaper or watching television',
    'Moving or speaking so slowly that other people could have noticed. Or the opposite—being so fidgety or restless that you have been moving around a lot more than usual',
    'Thoughts that you would be better off dead or of hurting yourself in some way',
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
    final severity = _phqSeverity(score);
    widget.state.screenings.add(ScreeningResult(tool: 'PHQ‑9', score: score, severity: severity, time: DateTime.now()));
    _showResultScreen(context, 'PHQ‑9', score, severity);
  }

  String _phqSeverity(int s) {
    if (s <= 4) return 'None';
    if (s <= 9) return 'Mild';
    if (s <= 14) return 'Moderate';
    if (s <= 19) return 'Moderately Severe';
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
      case 'None':
        return Colors.green;
      case 'Mild':
        return Colors.orange;
      case 'Moderate':
        return Colors.deepOrange;
      case 'Moderately Severe':
        return Colors.red[600]!;
      case 'Severe':
        return Colors.red;
      default:
        return Colors.black;
    }
  }

  String _getMessageForSeverity(String severity) {
    switch (severity) {
      case 'None':
        return 'It seems like your symptoms are minimal. Keep up the good work!';
      case 'Mild':
        return 'Your score suggests mild depression. It might be helpful to try some self-care activities.';
      case 'Moderate':
        return 'Your score indicates moderate depression. Consider reaching out to a counselor or using additional resources.';
      case 'Moderately Severe':
        return 'Your score is in the moderately severe range. It is highly recommended that you seek professional support.';
      case 'Severe':
        return 'This suggests severe depression. Please seek immediate professional help or contact a crisis line.';
      default:
        return 'This is not a diagnosis. If you are concerned, please seek professional help.';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PHQ‑9 Test'),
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
