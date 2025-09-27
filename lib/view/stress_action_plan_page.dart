// lib/exercises/stress_action_plan_page.dart

import 'package:flutter/material.dart';
import 'package:mental/exercises/sleep.dart';
import 'package:mental/models/demo_state.dart';
import 'package:mental/exercises/breathing_exercise_page.dart';
import 'package:mental/widgets/grounding_page.dart';
import 'package:mental/journaling/journal_page.dart';

// Data model for the action plan
class StressActionPlan {
  final String trigger;
  final String symptom;
  final List<String> recommendations;

  StressActionPlan({
    required this.trigger,
    required this.symptom,
    required this.recommendations,
  });
}

class StressActionPlanPage extends StatefulWidget {
  final DemoState state;
  const StressActionPlanPage({super.key, required this.state});

  @override
  State<StressActionPlanPage> createState() => _StressActionPlanPageState();
}

class _StressActionPlanPageState extends State<StressActionPlanPage> {
  String? _selectedTrigger;
  String? _selectedSymptom;
  StressActionPlan? _actionPlan;

  final List<String> _triggers = [
    'Exams', 'Social Pressure', 'Financial Worries', 'Family', 'Other'
  ];

  final List<String> _symptoms = [
    'Trouble Sleeping', 'Poor Concentration', 'Irritability', 'Anxiety', 'Physical Symptoms', 'Other'
  ];

  void _generatePlan() {
    if (_selectedTrigger != null && _selectedSymptom != null) {
      final List<String> recommendations = [];

      // Logic to generate personalized recommendations
      if (_selectedSymptom == 'Trouble Sleeping') {
        recommendations.add('Try the 1-Minute Breathing exercise before bed.');
        recommendations.add('Check out the Sleep Toolkit for tips on winding down.');
      }
      if (_selectedSymptom == 'Poor Concentration') {
        recommendations.add('Do a Grounding 5-4-3-2-1 exercise to refocus.');
        recommendations.add('Take a short break and journal about what\'s on your mind.');
      }
      if (_selectedSymptom == 'Anxiety' || _selectedSymptom == 'Irritability') {
        recommendations.add('Use the 1-Minute Breathing exercise to calm down.');
        recommendations.add('Write down your thoughts in the journal.');
      }

      setState(() {
        _actionPlan = StressActionPlan(
          trigger: _selectedTrigger!,
          symptom: _selectedSymptom!,
          recommendations: recommendations,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stress Action Plan', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'What\'s causing your stress?',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _buildChoiceChips(_triggers, (value) => setState(() => _selectedTrigger = value)),
            const SizedBox(height: 24),
            Text(
              'How is stress affecting you?',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _buildChoiceChips(_symptoms, (value) => setState(() => _selectedSymptom = value)),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: (_selectedTrigger != null && _selectedSymptom != null) ? _generatePlan : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green[700],
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              child: const Text('Generate My Plan', style: TextStyle(fontSize: 18)),
            ),
            if (_actionPlan != null) ...[
              const SizedBox(height: 32),
              _buildPlanCard(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildChoiceChips(List<String> options, Function(String) onSelected) {
    return Wrap(
      spacing: 8.0,
      runSpacing: 8.0,
      children: options.map((option) {
        final isSelected = (_selectedTrigger == option) || (_selectedSymptom == option);
        return ChoiceChip(
          label: Text(option),
          selected: isSelected,
          onSelected: (_) => onSelected(option),
          selectedColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
          backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          side: isSelected
              ? BorderSide(color: Theme.of(context).colorScheme.primary, width: 2)
              : BorderSide.none,
        );
      }).toList(),
    );
  }

  Widget _buildPlanCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your Personalized Stress Plan',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text('Trigger: ${_actionPlan!.trigger}'),
            Text('Symptom: ${_actionPlan!.symptom}'),
            const SizedBox(height: 16),
            const Text(
              'Recommendations:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ..._actionPlan!.recommendations.map((rec) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: _buildRecommendationTile(rec),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildRecommendationTile(String recommendation) {
    VoidCallback? onTap;
    IconData icon = Icons.info_outline;
    
    if (recommendation.contains('Breathing')) {
      onTap = () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BreathingExercisePage()));
      icon = Icons.favorite_border_rounded;
    } else if (recommendation.contains('Grounding')) {
      onTap = () => Navigator.push(context, MaterialPageRoute(builder: (_) => const GroundingPage()));
      icon = Icons.explore_outlined;
    } else if (recommendation.contains('journal')) {
      onTap = () => Navigator.push(context, MaterialPageRoute(builder: (_) => const JournalPage()));
      icon = Icons.edit_note_rounded;
    } else if (recommendation.contains('Sleep')) {
      onTap = () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SleepToolkitPage()));
      icon = Icons.bedtime_outlined;
    }

    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(recommendation),
      trailing: onTap != null ? const Icon(Icons.arrow_forward_ios, size: 16) : null,
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      tileColor: Colors.grey[50],
    );
  }
}