import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mental/data_visualization/mood_trend_graph.dart';
import 'package:mental/journaling/journal_page.dart';
import 'package:mental/models/demo_state.dart';
import 'package:mental/widgets/quick_exercises.dart';

class HomeTab extends StatefulWidget {
  final DemoState state;
  final VoidCallback goAdmin;
  const HomeTab({super.key, required this.state, required this.goAdmin});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  String? selectedMood;
  final moodOptions = const ['Great', 'Good', 'Okay', 'Low', 'Down'];
  final PageController _pageController = PageController(viewportFraction: 0.9);
  final List<String> highlightImages = [
    'https://cdn.indiabioscience.org/imager/articles/231610/Paksh_Featured_V2_277f9d8807f2ed352b34d73616cc90cc.webp',
    'https://plus.unsplash.com/premium_photo-1664378616928-dc6842677183?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    'https://i.pinimg.com/736x/b2/b9/7f/b2b97fab420adedeb0f6c43592a6105a.jpg',
    'https://images.unsplash.com/photo-1564121211835-e88c852648ab?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    'https://i.pinimg.com/736x/c8/bd/cf/c8bdcf93837dff33036dedf5e54895dd.jpg',
  ];

  int _currentPage = 0;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_pageController.hasClients) {
        _currentPage++;
        if (_currentPage >= highlightImages.length) _currentPage = 0;
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });

    _pageController.addListener(() {
      int page = _pageController.page!.round();
      if (page != _currentPage) {
        setState(() {
          _currentPage = page;
        });
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildHighlightsCarousel(),
        const SizedBox(height: 24),
        _buildMoodCheckinCard(),
        const SizedBox(height: 24),
        MoodTrendGraph(moods: widget.state.moods),
        const SizedBox(height: 24),
        const QuickExercises(),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const JournalPage()));
            },
            icon: const Icon(Icons.edit_note_rounded),
            label: const Text('Start Journaling'),
          ),
        ),
        const SizedBox(height: 100),
      ],
    );
  }

  Widget _buildHighlightsCarousel() {
    return Column(
      children: [
        SizedBox(
          height: 200,
          child: PageView.builder(
            controller: _pageController,
            itemCount: highlightImages.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16.0),
                  child: Image.network(
                    highlightImages[index],
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(highlightImages.length, (index) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4.0),
              height: 8.0,
              width: _currentPage == index ? 24.0 : 8.0,
              decoration: BoxDecoration(
                color: _currentPage == index
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.onSurfaceVariant,
                borderRadius: BorderRadius.circular(12),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildMoodCheckinCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('How are you feeling today?',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: moodOptions
                  .map((mood) => GestureDetector(
                        onTap: () => setState(() => selectedMood = mood),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          decoration: BoxDecoration(
                            color: selectedMood == mood
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(context).colorScheme.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(16),
                            border: selectedMood == mood
                                ? Border.all(color: Colors.green, width: 2)
                                : Border.all(color: Colors.transparent),
                          ),
                          child: Text(_moodLabel(mood),
                              style: TextStyle(
                                  color: selectedMood == mood ? Colors.white : Colors.black87,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ))
                  .toList(),
            ),
            const SizedBox(height: 20),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.icon(
                onPressed: selectedMood == null
                    ? null
                    : () {
                        widget.state.moods.add(MoodEntry(DateTime.now(), selectedMood!));
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Mood saved!')));
                        setState(() => selectedMood = null);
                      },
                icon: const Icon(Icons.check),
                label: const Text('Save Mood'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _moodLabel(String m) {
    switch (m) {
      case 'Great':
        return '😄 Great';
      case 'Good':
        return '🙂 Good';
      case 'Okay':
        return '😐 Okay';
      case 'Low':
        return '😔 Low';
      default:
        return '😢 Down';
    }
  }
}