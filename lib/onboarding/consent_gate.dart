import 'package:flutter/material.dart';
import 'package:mental/navigation/shell.dart';
import 'package:mental/onboarding/crisis_card.dart';

class ConsentGate extends StatefulWidget {
  final VoidCallback onLogout;
  const ConsentGate({super.key, required this.onLogout});

  @override
  State<ConsentGate> createState() => _ConsentGateState();
}

class _ConsentGateState extends State<ConsentGate> {
  bool consent = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Welcome'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Log Out',
            onPressed: widget.onLogout,
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CrisisCard(),
              const SizedBox(height: 24),
              Text(
                'Purpose & Privacy',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 8),
              const Text(
                'This app provides students in higher education with digital mental health and psychological support, including self‑help tips, mood tracking, screening questionnaires, peer support, and confidential counsellor booking. It aims to promote well‑being and early identification of mental health concerns. All data is stored locally or anonymously. No personal information is shared. The app is not a medical device and does not replace professional care. For emergencies, use national or campus helplines.',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w400),
              ),
              const SizedBox(height: 25),
              Row(
                children: [
                  Switch(
                    value: consent,
                    onChanged: (v) => setState(() => consent = v),
                  ),
                  const Expanded(
                    child: Text('I understand and consent to use this app.'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Let\'s Start'),
                  onPressed: consent
                      ? () => Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const Shell(),
                            ),
                          )
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Theme.of(context).colorScheme.onPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
