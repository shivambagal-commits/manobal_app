import 'package:flutter/material.dart';
import 'package:mental/models/demo_state.dart';
import 'package:mental/view/student_welfare_page.dart';
import 'package:mental/view/ethicraft_page.dart';

class PeerTab extends StatefulWidget {
  final DemoState state;
  const PeerTab({super.key, required this.state});

  @override
  State<PeerTab> createState() => _PeerTabState();
}

class _PeerTabState extends State<PeerTab> {
  final post = TextEditingController();
  final tags = TextEditingController();

  @override
  void dispose() {
    post.dispose();
    tags.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final approved = widget.state.peerPosts.where((p) => p.isApproved).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // --- Student Welfare Club Section ---
        Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.group, size: 40, color: Colors.blue),
                    const SizedBox(width: 16),
                    Text(
                      'Student Welfare Club',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'A community dedicated to supporting student well-being, offering resources and a safe space.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const StudentWelfarePage(),
                        ),
                      );
                    },
                    child: const Text('View Details'),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),

        // --- Ethicraft Club Section ---
        Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.lightbulb_outline,
                      size: 40,
                      color: Colors.orange,
                    ),
                    const SizedBox(width: 16),
                    Text(
                      'Ethicraft',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Ethicraft is a student club dedicated to inner harmony and personal growth.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const EthicraftPage(),
                        ),
                      );
                    },
                    child: const Text('View Details'),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 32),

        // --- Peer Support Section ---
        Text(
          'Peer Support Forum',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: post,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: 'Share anonymously… ',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            filled: true,
            fillColor: Theme.of(context).colorScheme.surfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: tags,
          decoration: InputDecoration(
            hintText: 'Tags (comma separated, e.g., anxiety, exam)',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            filled: true,
            fillColor: Theme.of(context).colorScheme.surfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: () {
                  if (post.text.trim().isEmpty) return;
                  widget.state.peerPosts.add(
                    PeerPost(
                      text: post.text.trim(),
                      tags:
                          tags.text
                              .split(',')
                              .map((e) => e.trim())
                              .where((e) => e.isNotEmpty)
                              .toList(),
                      isApproved: false,
                    ),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Submitted for moderation',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onPrimary,
                        ),
                      ),
                      backgroundColor: Theme.of(context).colorScheme.primary,
                    ),
                  );
                  setState(() {
                    post.clear();
                    tags.clear();
                    FocusScope.of(context).unfocus();
                  });
                },
                icon: const Icon(Icons.send_rounded),
                label: const Text('Post Anonymously'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          'Recent Posts',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        if (approved.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                'No approved posts yet. Be the first to share!',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontStyle: FontStyle.italic,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          )
        else
          ...approved.reversed.map(
            (p) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: ListTile(
                  isThreeLine: true,
                  title: Text(
                    p.text,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4.0),
                    child: Text(
                      p.tags.isEmpty
                          ? 'No tags'
                          : p.tags.map((t) => '#$t').join(' '),
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                    ),
                  ),
                  trailing: SizedBox(
                    width: 60,
                    child: FittedBox(
                      // <-- Added FittedBox here
                      fit: BoxFit.scaleDown,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(
                              minWidth: 30,
                              minHeight: 30,
                            ),
                            iconSize: 20,
                            onPressed: () => setState(() => p.upvotes++),
                            icon: Icon(
                              Icons.thumb_up_alt_outlined,
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                            tooltip: 'Upvote',
                          ),
                          const SizedBox(height: 2),
                          Text(
                            p.upvotes.toString(),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
