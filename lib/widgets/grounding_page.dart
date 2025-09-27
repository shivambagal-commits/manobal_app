import 'package:flutter/material.dart';

class GroundingPage extends StatefulWidget {
  const GroundingPage({super.key});

  @override
  State<GroundingPage> createState() => _GroundingPageState();
}

class _GroundingPageState extends State<GroundingPage>
    with SingleTickerProviderStateMixin {
  // typed list of maps (values are Object so we cast when reading)
  final List<Map<String, Object>> steps = [
    {'title': '5 things you can SEE', 'icon': Icons.remove_red_eye},
    {'title': '4 things you can TOUCH', 'icon': Icons.touch_app},
    {'title': '3 things you can HEAR', 'icon': Icons.hearing},
    {'title': '2 things you can SMELL', 'icon': Icons.local_florist},
    {'title': '1 thing you can TASTE', 'icon': Icons.fastfood},
  ];

  int currentStep = 0;
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _controller.forward();
  }

  void _nextStep() {
    if (currentStep < steps.length - 1) {
      setState(() => currentStep++);
      _controller.forward(from: 0);
    } else {
      // final message
      showDialog(
        context: context,
        builder:
            (_) => AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: const Text("Well done 🎉"),
              content: const Text(
                "You completed the 5-4-3-2-1 grounding exercise.\n\nNotice how you feel now — calmer and more present.",
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                  child: const Text("Close"),
                ),
              ],
            ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // read the step and cast values to concrete types
    final Map<String, Object> step = steps[currentStep];
    final String title = step['title'] as String;
    final IconData icon = step['icon'] as IconData;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Grounding 5-4-3-2-1"),
        backgroundColor: Colors.teal,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFB2DFDB), Color(0xFF80CBC4)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
        child: Column(
          children: [
            // Progress indicator (1/5)
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                '${currentStep + 1}/${steps.length}',
                style: const TextStyle(fontSize: 14, color: Colors.black54),
              ),
            ),
            const SizedBox(height: 20),

            Expanded(
              child: Center(
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Card(
                    elevation: 10,
                    color: Colors.white.withOpacity(0.95),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 36.0,
                        horizontal: 24,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(icon, size: 72, color: Colors.teal.shade700),
                          const SizedBox(height: 24),
                          Text(
                            title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 18),
                          const Text(
                            'Take a moment and list the items out loud or in your head. '
                            'Move to the next step when you feel ready.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            // Buttons row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Back button
                TextButton(
                  onPressed:
                      currentStep > 0
                          ? () {
                            setState(() => currentStep--);
                            _controller.forward(from: 0);
                          }
                          : null,
                  child: const Text('Back'),
                ),

                // Primary action
                ElevatedButton(
                  onPressed: _nextStep,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal.shade700,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    currentStep < steps.length - 1 ? 'Next Step ➜' : 'Finish ✔',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
