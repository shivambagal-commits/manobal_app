import 'package:flutter/material.dart';
import 'package:mental/exercises/breathing_exercise_page.dart';
import 'package:mental/exercises/mindfulness_audio_player.dart';
// import 'package:mental/exercises/sleep_log_page.dart';
import 'package:mental/view/sleep_log.dart'; // Add this import

class SleepToolkitPage extends StatelessWidget {
  const SleepToolkitPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Sleep Toolkit",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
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
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green[100]!, Colors.green[200]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildSectionTitle("Sleep Hygiene Basics", context),
            _buildCard(
              context: context,
              icon: Icons.check_circle,
              title: "Do’s",
              content: "Fixed bedtime, no caffeine post-6 PM, dark/quiet room, no heavy meals late.",
            ),
            _buildCard(
              context: context,
              icon: Icons.cancel,
              title: "Don’ts",
              content: "Avoid doomscrolling in bed, irregular naps, or studying on the bed.",
            ),
            const SizedBox(height: 20),
            _buildSectionTitle("Wind-Down Routine", context),
            _buildStep(
              context,
              title: "Breathing Exercise",
              description: "Follow a simple 4-7-8 breathing exercise to calm your mind.",
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const BreathingExercisePage()));
              },
            ),
            _buildStep(
              context,
              title: "Guided Relaxation",
              description: "A short body scan audio to help you fall asleep.",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MindfulnessAudioPlayer(
                      title: "Relaxation Audio",
                      audioAssetPath: "audio/mindfulness_audio.mp3",
                    ),
                  ),
                );
              },
            ),
            _buildStep(
              context,
              title: "Stretch Flow",
              description: "3 simple stretches before bed.",
            ),
            _buildStep(
              context,
              title: "Reflection",
              description: "Write 1–2 lines of gratitude or stress dump.",
            ),
            const SizedBox(height: 20),
            _buildSectionTitle("Sleep Aids", context),
            _buildCard(
              context: context,
              icon: Icons.music_note,
              title: "White Noise & Sounds",
              content: "Rain, fan, brown noise, nature sounds.",
            ),
            const SizedBox(height: 20),
            _buildSectionTitle("Log Your Sleep", context),
            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green[600],
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                onPressed: () {
                  // This is the only line changed to navigate to the new page
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const SleepLogPage()));
                },
                icon: const Icon(Icons.nightlight_round),
                label: const Text("Log Tonight’s Sleep"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- New functions for sleep logging ---

  // Removed _showSleepLogDialog and _showSuccessMessage as they are no longer needed for this navigation

  // --- Existing widget builder methods ---

  Widget _buildSectionTitle(String text, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.green[900],
        ),
      ),
    );
  }

  Widget _buildCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 28, color: Colors.green),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    content,
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep(BuildContext context, {required String title, required String description, VoidCallback? onTap}) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Row(
            children: [
              Icon(Icons.check_box_outlined, color: Colors.green[700]),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      description,
                      style: const TextStyle(color: Colors.black54),
                    ),
                  ],
                ),
              ),
              if (onTap != null) const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black45),
            ],
          ),
        ),
      ),
    );
  }
}