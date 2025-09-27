import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class CrisisCard extends StatelessWidget {
  final List<Map<String, String>> contacts = const [
    {
      'name': 'Shantanu Mapare (advisor)',
      'detail': '+91-9373345453',
    },
    {
      'name': 'Campus Counsellor',
      'detail': '+91-9786-247-723',
    },
  ];

  const CrisisCard({super.key});

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber.replaceAll(RegExp(r'[^0-9+]'), ''), // Cleans up the number
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      // Handle error: show a snackbar or dialog if the call can't be made
      // For this example, we just throw an error.
      throw 'Could not launch $launchUri';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 8,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [Colors.green[50]!, Colors.teal[50]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.health_and_safety_outlined,
                    color: Theme.of(context).colorScheme.primary,
                    size: 30,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Crisis Support',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.green[900],
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'If you or someone is in danger, call now.',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[800],
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 16),
              ...contacts.map((c) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: Row(
                    children: [
                      Icon(Icons.phone_in_talk, color: Colors.green[700], size: 24),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              c['name']!,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              c['detail']!,
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () => _makePhoneCall(c['detail']!),
                        icon: Icon(Icons.call, color: Theme.of(context).colorScheme.primary),
                        label: Text('Call', style: TextStyle(color: Theme.of(context).colorScheme.primary)),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ),
    );
  }
}