import 'package:flutter/material.dart';

class EthicraftPage extends StatelessWidget {
  const EthicraftPage({super.key});

  @override
  Widget build(BuildContext context) {
    // These are example images. Replace with your club's images.
    final List<String> clubImages = [
      'https://krishnadasswami.com/wp-content/uploads/2020/04/004-Sri_Sri_Radha_Shyamsundar_with_Lalita_Vishakha_-_2560x1600.png',
      'https://www.iskcon.org/img/photo-gallery/10365885_10202002266641199_7958980366927095705_n.jpg',
      'https://static.sadhguru.org/d/46272/1626099406-science-of-meditation-49951022-c.jpg',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ethicraft'),
        backgroundColor: Theme.of(context).colorScheme.tertiary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Image Carousel ---
            SizedBox(
              height: 250,
              child: PageView.builder(
                itemCount: clubImages.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        clubImages[index],
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- Club Information ---
                  Text(
                    'Meditation, Dhyanyog, and Krishna Consciousness',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Ethicraft is a student club dedicated to inner harmony and personal growth. We practice meditation, Dhyanyog, and explore the principles of Krishna consciousness to help students find peace, purpose, and balance in their lives. Our sessions are open to everyone, regardless of background or belief.',
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 24),

                  // --- Join Button ---
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Join request sent!')),
                        );
                      },
                      icon: const Icon(Icons.person_add_alt_1),
                      label: const Text('Join the Club'),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),
                  
                  // --- Key Activities Section ---
                  Text(
                    'Our Key Practices',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  ListTile(
                    leading: const Icon(Icons.self_improvement),
                    title: const Text('Guided Meditation Sessions'),
                    subtitle: const Text('Daily sessions to reduce stress and improve focus.'),
                  ),
                  ListTile(
                    leading: const Icon(Icons.wb_sunny),
                    title: const Text('Dhyanyog'),
                    subtitle: const Text('Workshops on advanced meditation techniques for spiritual growth.'),
                  ),
                  ListTile(
                    leading: const Icon(Icons.spa),
                    title: const Text('Krishna Consciousness Philosophy'),
                    subtitle: const Text('Study and discussion groups to understand the timeless teachings.'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}