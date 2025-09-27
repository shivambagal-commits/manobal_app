import 'package:flutter/material.dart';
import 'package:mental/exercises/breathing_exercise_page.dart';
import 'package:mental/exercises/mindfulness_audio_player.dart';
import 'package:mental/exercises/sleep.dart';
// import 'package:mental/exercises/sleep_toolkit_page.dart';
// import 'package:mental/exercises/stress_action_plan_page.dart';
import 'package:mental/models/demo_state.dart';
import 'package:mental/view/stress_action_plan_page.dart';

class ResourcesTab extends StatelessWidget {
  final DemoState state;
  const ResourcesTab({super.key, required this.state});

  final List<Map<String, dynamic>> items = const [
    {
      'title': '1-Minute Breathing',
      'type': 'Breathing',
      'lang': 'English',
      'desc': 'A guided 4-4-6 breathing exercise to calm your nervous system.',
      'icon': Icons.favorite_border_rounded,
    },
    {
      'title': 'Mindfulness for Students',
      'type': 'Audio',
      'lang': 'English',
      'desc': 'A guided audio to help you relax and focus.',
      'audio_path': 'audio/mindfulness_audio.mp3',
      'icon': Icons.headphones_outlined,
    },
    {
      'title': 'Stress Action Plan',
      'type': 'Guide',
      'lang': 'English', // Updated language for this feature
      'desc': 'Get a personalized plan to manage your stress.',
      'icon': Icons.bolt,
    },
    {
      'title': 'Sleep Toolkit',
      'type': 'Guide',
      'lang': 'English',
      'desc': 'Sleep hygiene & wind-down routine.',
      'icon': Icons.bedtime_outlined,
    },
  ];

  void _navigateToExercise(BuildContext context, Map<String, dynamic> item) {
    if (item['type'] == 'Breathing') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const BreathingExercisePage()),
      );
    } else if (item['type'] == 'Audio') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => MindfulnessAudioPlayer(
            title: item['title']!,
            audioAssetPath: item['audio_path']!,
          ),
        ),
      );
    } else if (item['type'] == 'Guide') {
      if (item['title'] == 'Sleep Toolkit') {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SleepToolkitPage()),
        );
      } else if (item['title'] == 'Stress Action Plan') {
        // Navigate to the new stress action plan page
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => StressActionPlanPage(state: state)),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Opening guide: ${item['title']}')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFE0F7FA), Color(0xFFB2EBF2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Interactive Exercises',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Colors.teal.shade900,
                  ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.8,
                ),
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  return InkWell(
                    onTap: () => _navigateToExercise(context, item),
                    borderRadius: BorderRadius.circular(16),
                    child: Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              item['icon'] as IconData,
                              size: 40,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              item['title'] as String,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item['desc'] as String,
                              style: Theme.of(context).textTheme.bodySmall,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 3,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}