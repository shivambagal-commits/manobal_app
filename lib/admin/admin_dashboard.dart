// ignore_for_file: unused_local_variable, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:mental/models/demo_state.dart';
import 'package:mental/auth/auth_page.dart';

class AdminDashboard extends StatelessWidget {
  final DemoState state;
  const AdminDashboard({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final moodBuckets = _moodBreakdown(state.moods);
    final totalScreens = state.screenings.length;
    final modPending = state.peerPosts.where((p) => !p.isApproved).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => AuthPage(onLoginSuccess: () {})),
                (Route<dynamic> route) => false,
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Anonymous Insights',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _AdminStatRow(state: state),
          const SizedBox(height: 24),
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Mood distribution (last 7 days)',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 16),
                _MoodDistributionBar(moodBuckets: moodBuckets),
              ]),
            ),
          ),
          const SizedBox(height: 24),
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Column(
              children: [
                ListTile(
                  title: Text('Moderation Queue',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                  trailing: Text(
                    modPending.toString(),
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                const Divider(),
                if (modPending == 0)
                  const Padding(
                    padding: EdgeInsets.all(24.0),
                    child: Text('No pending posts for moderation.', style: TextStyle(fontStyle: FontStyle.italic)),
                  )
                else
                  ...state.peerPosts.where((p) => !p.isApproved).map((p) => _ModerationPostCard(
                        post: p,
                        onApprove: () => _approve(context, p, true),
                        onReject: () => _approve(context, p, false),
                      ))
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Map<String, int> _moodBreakdown(List<MoodEntry> list) {
    final labels = ['Great', 'Good', 'Okay', 'Low', 'Down'];
    final map = {for (var l in labels) l: 0};
    final cutoff = DateTime.now().subtract(const Duration(days: 7));
    for (final m in list) {
      if (m.when.isAfter(cutoff)) map[m.label] = (map[m.label] ?? 0) + 1;
    }
    return map;
  }

  void _approve(BuildContext context, PeerPost p, bool ok) {
    if (ok) {
      p.isApproved = true;
    } else {
      final s = state.peerPosts;
      s.remove(p);
    }
    (context as Element).markNeedsBuild();
  }
}

class _AdminStatRow extends StatelessWidget {
  final DemoState state;
  const _AdminStatRow({required this.state});
  @override
  Widget build(BuildContext context) {
    final moodCount = state.moods.length;
    final bookings = state.bookings.length;
    final approvedPosts = state.peerPosts.where((p) => p.isApproved).length;
    final modPending = state.peerPosts.where((p) => !p.isApproved).length;

    return Wrap(spacing: 12, runSpacing: 12, children: [
      AdminStat('Mood check-ins', moodCount.toString()),
      AdminStat('Bookings', bookings.toString()),
      AdminStat('Peer posts', approvedPosts.toString()),
      AdminStat('Moderation', modPending.toString()),
    ]);
  }
}

class AdminStat extends StatelessWidget {
  final String label;
  final String value;
  const AdminStat(this.label, this.value, {super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MoodDistributionBar extends StatelessWidget {
  final Map<String, int> moodBuckets;
  const _MoodDistributionBar({required this.moodBuckets});

  @override
  Widget build(BuildContext context) {
    final max = (moodBuckets.values.isEmpty) ? 1 : (moodBuckets.values.reduce((a, b) => a > b ? a : b)).clamp(1, 999);
    final moodColors = {
      'Great': Colors.green.shade600,
      'Good': Colors.lightGreen.shade600,
      'Okay': Colors.amber.shade600,
      'Low': Colors.orange.shade600,
      'Down': Colors.red.shade600,
    };
    return Column(
      children: moodBuckets.entries.map((e) {
        final pct = (e.value / max);
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6.0),
          child: Row(
            children: [
              SizedBox(width: 64, child: Text(e.key, style: const TextStyle(fontWeight: FontWeight.w500))),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Stack(
                    children: [
                      Container(height: 16, color: Colors.grey.withOpacity(0.2)),
                      FractionallySizedBox(
                        widthFactor: pct,
                        child: Container(
                          height: 16,
                          decoration: BoxDecoration(
                            color: moodColors[e.key] ?? Colors.grey,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(width: 24, child: Text(e.value.toString(), textAlign: TextAlign.right)),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _ModerationPostCard extends StatelessWidget {
  final PeerPost post;
  final VoidCallback onApprove;
  final VoidCallback onReject;
  const _ModerationPostCard({
    required this.post,
    required this.onApprove,
    required this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Text(post.text, style: const TextStyle(fontWeight: FontWeight.w500)),
        subtitle: Text(post.tags.isEmpty ? 'No tags' : post.tags.map((t) => '#$t').join(' ')),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: onApprove,
              icon: Icon(Icons.check_circle, color: Colors.green.shade600),
              tooltip: 'Approve',
            ),
            IconButton(
              onPressed: onReject,
              icon: Icon(Icons.cancel, color: Colors.red.shade600),
              tooltip: 'Reject',
            ),
          ],
        ),
      ),
    );
  }
}