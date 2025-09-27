import 'package:flutter/material.dart';
import 'package:mental/exercises/breathing_exercise_page.dart';
import 'package:mental/view/thought_reframe_page.dart';
import 'package:mental/widgets/grounding_page.dart';
// import 'package:mental/exercises/thought_reframe_page.dart'; // Import the new page

class QuickExercises extends StatelessWidget {
  const QuickExercises({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 4),
          child: Text(
            'Quick Exercises',
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 8),

        // Card 1: 1-minute Breathing
        GestureDetector(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const BreathingExercisePage(),
              ),
            );
          },
          child: const Card(
            elevation: 2,
            child: ListTile(
              title: Text(
                '1-minute Breathing',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              subtitle: Text('Inhale 4 • Hold 4 • Exhale 6 • Repeat ×5'),
              leading: Icon(Icons.psychology_outlined),
            ),
          ),
        ),

        // Card 2: Thought Reframe (CBT)
        GestureDetector(
          onTap: () {
            // Navigate to the new Thought Reframe Page
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const ThoughtReframePage(),
              ),
            );
          },
          child: const Card(
            elevation: 2,
            child: ListTile(
              title: Text(
                'Thought Reframe (CBT)',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              subtitle: Text(
                  'Notice thought • Evidence for/against • Balanced alternative • Small action'),
              leading: Icon(Icons.psychology_outlined),
            ),
          ),
        ),

        // Card 3: Grounding 5-4-3-2-1
        GestureDetector(
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (context){return GroundingPage();}));
          },
          child: const Card(
            elevation: 2,
            child: ListTile(
              title: Text(
                'Grounding 5-4-3-2-1',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              subtitle: Text('5 see • 4 touch • 3 hear • 2 smell • 1 taste'),
              leading: Icon(Icons.psychology_outlined),
            ),
          ),
        ),
      ],
    );
  }
}