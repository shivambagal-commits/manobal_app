import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class BreathingExercisePage extends StatefulWidget {
  const BreathingExercisePage({super.key});

  @override
  State<BreathingExercisePage> createState() => _BreathingExercisePageState();
}

class _BreathingExercisePageState extends State<BreathingExercisePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final AudioPlayer _player = AudioPlayer();

  int _step = 0;
  int _repetition = 1;
  static const int _maxRepetitions = 5;

  final List<Map<String, dynamic>> _breathingSequence = [
    {'label': 'Inhale', 'duration': 4},
    {'label': 'Hold', 'duration': 4},
    {'label': 'Exhale', 'duration': 6},
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _startNextStep();
        }
      });
    _startNextStep();
    _playMusic();
  }

  Future<void> _playMusic() async {
    // Place your calming mp3 file under assets/audio/breathe.mp3
    // Add in pubspec.yaml:
    // assets:
    //   - assets/audio/breathe.mp3
    await _player.setReleaseMode(ReleaseMode.loop);
    await _player.play(AssetSource("audio/breathe.mp3"));
  }

  void _startNextStep() {
    if (_repetition > _maxRepetitions) return;

    if (_step >= _breathingSequence.length) {
      _step = 0;
      _repetition++;
      if (_repetition > _maxRepetitions) {
        setState(() {});
        return;
      }
    }

    setState(() {});
    _controller.duration = Duration(seconds: _breathingSequence[_step]['duration'] as int);
    _controller.forward(from: 0.0);
    _step++;
  }

  @override
  void dispose() {
    _controller.stop();
    _controller.dispose();
    _player.stop();
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_repetition > _maxRepetitions) {
      return Scaffold(
        appBar: AppBar(title: const Text('Breathing Exercise')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("✨ Exercise Complete! ✨",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Go Back"),
              ),
            ],
          ),
        ),
      );
    }

    final currentStep = _breathingSequence[
        (_step - 1 + _breathingSequence.length) % _breathingSequence.length];
    final label = currentStep['label'] as String;
    final duration = currentStep['duration'] as int;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Breathing Exercise'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // Animated Gradient Background
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.blue.shade800.withOpacity(0.6 + 0.4 * _controller.value),
                      Colors.teal.shade400.withOpacity(0.6 + 0.4 * (1 - _controller.value)),
                    ],
                  ),
                ),
              );
            },
          ),

          // Main breathing circle
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Repetition: $_repetition / $_maxRepetitions',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        )),
                const SizedBox(height: 30),
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    double sizeFactor;
                    if (label == 'Inhale') {
                      sizeFactor = _controller.value;
                    } else if (label == 'Exhale') {
                      sizeFactor = 1.0 - _controller.value;
                    } else {
                      sizeFactor = 1.0;
                    }

                    final size = 150.0 + sizeFactor * 80;
                    return Container(
                      width: size,
                      height: size,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            Colors.white.withOpacity(0.9),
                            Colors.blueAccent.withOpacity(0.5),
                          ],
                          stops: const [0.3, 1.0],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blueAccent.withOpacity(0.4),
                            blurRadius: 30,
                            spreadRadius: sizeFactor * 20,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          label,
                          style: const TextStyle(
                            color: Colors.black87,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 40),
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    final remaining = (duration * (1 - _controller.value)).ceil();
                    return Text(
                      "$remaining",
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
