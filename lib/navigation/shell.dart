import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:mental/admin/admin_dashboard.dart';
import 'package:mental/chatbot/chat_controller.dart';
import 'package:mental/chatbot/chat_view.dart';
import 'package:mental/models/demo_state.dart';
import 'package:mental/models/student.dart';
import 'package:mental/navigation/profile_page.dart';
import 'package:mental/onboarding/crisis_card.dart';
import 'package:mental/tabs/booking_tab.dart';
import 'package:mental/tabs/home_tab.dart';
import 'package:mental/tabs/peer_tab.dart';
import 'package:mental/tabs/resources_tab.dart';
import 'package:mental/tabs/screening_tab.dart';

class Shell extends StatefulWidget {
  const Shell({super.key});
  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int index = 0;
  final appState = DemoState();
  String userName = '';

  @override
  void initState() {
    super.initState();
    final user = FirebaseAuth.instance.currentUser;
    if (user != null && user.email != null) {
      userName = user.email!.split('@')[0];
      // Capitalize first letter
      userName = userName.isNotEmpty
          ? userName[0].toUpperCase() + userName.substring(1)
          : 'User';
    } else {
      userName = 'User';
    }
  }

  @override
  Widget build(BuildContext context) {
    final tabs = const [
      BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
      BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Lets Talk'),
      BottomNavigationBarItem(icon: Icon(Icons.assignment_turned_in_outlined), label: 'Self-Test'),
      BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined), label: 'Counsellor'),
      BottomNavigationBarItem(icon: Icon(Icons.forum_outlined), label: 'Peer group'),
      BottomNavigationBarItem(icon: Icon(Icons.folder_special_outlined), label: 'Resources'),
    ];

    final pages = [
      HomeTab(state: appState, goAdmin: _openAdmin),
      ChangeNotifierProvider(create: (_) => ChatController(), child: const ChatScreen()),
      ScreeningTab(state: appState),
      BookingTab(state: appState),
      PeerTab(state: appState),
      ResourcesTab(state: appState),
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.person_outline),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProfilePage(
                  student: Student(
                    name: userName,
                    college: '',
                    phone: '',
                    email: FirebaseAuth.instance.currentUser?.email ?? '',
                    imageUrl: '',
                  ),
                ),
              ),
            );
          },
        ),
        title: RichText(
          text: TextSpan(
            text: 'Welcome ',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w500,
              color: Color.fromARGB(179, 9, 7, 7),
            ),
            children: [
              TextSpan(
                text: '$userName 😊',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      color: Colors.black45,
                      offset: const Offset(1, 1),
                      blurRadius: 2,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Institute Login',
            icon: const Icon(Icons.school),
            onPressed: () {},
          ),
          IconButton(
            tooltip: 'Admin Dashboard',
            icon: const Icon(Icons.admin_panel_settings),
            onPressed: _openAdmin,
          ),
        ],
      ),
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        destinations: tabs.map((t) => NavigationDestination(icon: t.icon, label: t.label!)).toList(),
        onDestinationSelected: (i) => setState(() => index = i),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      ),
      floatingActionButton: index == 0
          ? FloatingActionButton.extended(
              onPressed: () => showModalBottomSheet(
                context: context,
                showDragHandle: true,
                builder: (_) => const SizedBox(height: 280, child: CrisisCard()),
              ),
              label: const Text('Crisis'),
              icon: const Icon(Icons.emergency_share),
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Theme.of(context).colorScheme.onPrimary,
              elevation: 4,
            )
          : null,
    );
  }

  void _openAdmin() {
    showDialog(
      context: context,
      builder: (c) {
        final pinController = TextEditingController();
        return AlertDialog(
          title: const Text('Admin Access'),
          content: TextField(
            controller: pinController,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Enter PIN'),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(c), child: const Text('Cancel')),
            FilledButton(
              onPressed: () {
                if (pinController.text.trim() == '1234') {
                  Navigator.pop(c);
                  Navigator.push(context, MaterialPageRoute(builder: (_) => AdminDashboard(state: appState)));
                }
              },
              child: const Text('Enter'),
            ),
          ],
        );
      },
    );
  }
}
