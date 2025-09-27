// lib/exercises/thought_reframe_page.dart
import 'package:flutter/material.dart';

// Data model for a saved thought reframe entry
class ThoughtReframeEntry {
  final String unhelpfulThought;
  final String evidenceFor;
  final String evidenceAgainst;
  final String balancedThought;
  final String actionPlan;
  final DateTime timestamp;

  ThoughtReframeEntry({
    required this.unhelpfulThought,
    required this.evidenceFor,
    required this.evidenceAgainst,
    required this.balancedThought,
    required this.actionPlan,
    required this.timestamp,
  });
}

class ThoughtReframePage extends StatefulWidget {
  const ThoughtReframePage({super.key});

  @override
  State<ThoughtReframePage> createState() => _ThoughtReframePageState();
}

class _ThoughtReframePageState extends State<ThoughtReframePage> {
  final _thoughtController = TextEditingController();
  final _evidenceForController = TextEditingController();
  final _evidenceAgainstController = TextEditingController();
  final _balancedThoughtController = TextEditingController();
  final _actionPlanController = TextEditingController();

  final List<ThoughtReframeEntry> _pastEntries = [];

  void _saveThoughtReframe() {
    if (_thoughtController.text.isNotEmpty && _balancedThoughtController.text.isNotEmpty) {
      final newEntry = ThoughtReframeEntry(
        unhelpfulThought: _thoughtController.text,
        evidenceFor: _evidenceForController.text,
        evidenceAgainst: _evidenceAgainstController.text,
        balancedThought: _balancedThoughtController.text,
        actionPlan: _actionPlanController.text,
        timestamp: DateTime.now(),
      );

      setState(() {
        _pastEntries.insert(0, newEntry);
        _thoughtController.clear();
        _evidenceForController.clear();
        _evidenceAgainstController.clear();
        _balancedThoughtController.clear();
        _actionPlanController.clear();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Thought reframe saved! 🧠')),
      );
    }
  }

  @override
  void dispose() {
    _thoughtController.dispose();
    _evidenceForController.dispose();
    _evidenceAgainstController.dispose();
    _balancedThoughtController.dispose();
    _actionPlanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thought Reframe', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.green[600]!, Colors.teal[900]!],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.save, color: Colors.white),
            onPressed: _saveThoughtReframe,
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green[50]!, Colors.green[100]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildStepCard(
                title: 'Step 1: Notice the Unhelpful Thought',
                hintText: 'e.g., "I\'m going to fail this exam."',
                controller: _thoughtController,
              ),
              const SizedBox(height: 16),
              _buildStepCard(
                title: 'Step 2: Evidence For & Against',
                hintText: 'What evidence do you have for this thought? What evidence do you have against it?',
                controller: _evidenceForController,
              ),
              const SizedBox(height: 16),
              _buildStepCard(
                title: 'Step 3: Create a Balanced Thought',
                hintText: 'e.g., "I\'m stressed about this exam, but I\'ve studied hard and know some of the material. I\'ll do my best."',
                controller: _balancedThoughtController,
              ),
              const SizedBox(height: 16),
              _buildStepCard(
                title: 'Step 4: Plan a Small Action',
                hintText: 'e.g., "I will review my flashcards for 15 minutes and then take a break."',
                controller: _actionPlanController,
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _saveThoughtReframe,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green[700],
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text('Save Reframe', style: TextStyle(fontSize: 18)),
              ),
              const SizedBox(height: 24),
              // Display past entries
              if (_pastEntries.isNotEmpty)
                ..._buildPastEntriesList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepCard({
    required String title,
    required String hintText,
    required TextEditingController controller,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            TextField(
              controller: controller,
              maxLines: null,
              keyboardType: TextInputType.multiline,
              decoration: InputDecoration(
                hintText: hintText,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildPastEntriesList() {
    return [
      const Text(
        'Past Reframe Entries',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF388E3C)),
      ),
      const SizedBox(height: 16),
      ..._pastEntries.map((entry) {
        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${entry.timestamp.day}/${entry.timestamp.month}/${entry.timestamp.year}',
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black54),
                ),
                const SizedBox(height: 8),
                Text('Thought: ${entry.unhelpfulThought}'),
                Text('Balanced: ${entry.balancedThought}'),
              ],
            ),
          ),
        );
      }).toList(),
    ];
  }
}