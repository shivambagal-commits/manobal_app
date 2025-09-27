import 'package:flutter/material.dart';

class StudentWelfarePage extends StatelessWidget {
  const StudentWelfarePage({super.key});

  @override
  Widget build(BuildContext context) {
    // These are example images. Replace with your club's images.
    final List<String> clubImages = [
      'https://thumbs.dreamstime.com/b/group-college-students-discussing-project-team-leader-laptop-campus-concept-teamwork-ideas-collaboration-260587799.jpg',
      'https://img.freepik.com/premium-photo/young-asian-indian-college-students-reading-books-studying-laptop-preparing-exam-working-group-project-while-sitting-grass-staircase-steps-college-campus_466689-8159.jpg',
      'https://static.toiimg.com/thumb/msid-112197504,width-400,resizemode-4/112197504.jpg',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Welfare Club'),
        backgroundColor: Theme.of(context).colorScheme.primary,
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
                    'About Our Club',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'The Student Welfare Club is a dedicated community focused on enhancing the well-being of every student. We provide a safe, supportive, and inclusive environment where you can find resources, attend workshops, and connect with peers. Our mission is to promote mental, physical, and emotional health across campus.',
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 24),

                  // --- Join Button ---
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () {
                        // Action for joining the club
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
                    'Our Key Activities',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  ListTile(
                    leading: const Icon(Icons.event),
                    title: const Text('Weekly Workshops'),
                    subtitle: const Text('Sessions on stress management, mindfulness, and healthy habits.'),
                  ),
                  ListTile(
                    leading: const Icon(Icons.people),
                    title: const Text('Peer-to-Peer Support'),
                    subtitle: const Text('Connect with trained student volunteers for a listening ear.'),
                  ),
                  ListTile(
                    leading: const Icon(Icons.healing),
                    title: const Text('Mental Health Campaigns'),
                    subtitle: const Text('Raising awareness and reducing the stigma around mental health.'),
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