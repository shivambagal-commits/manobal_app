class DemoState {
  final List<MoodEntry> moods = [];
  final List<Booking> bookings = [];
  final List<PeerPost> peerPosts = [
    PeerPost(text: 'Any tips to manage exam anxiety?', isApproved: true, tags: ['exam', 'anxiety']),
    PeerPost(text: 'Looking for a study buddy in ECE 2nd year', isApproved: true, tags: ['peer', 'support']),
  ];
  final List<ScreeningResult> screenings = [];
}

class MoodEntry {
  final DateTime when;
  final String label;
  MoodEntry(this.when, this.label);
}

class Booking {
  final String nameCode;
  final String reason;
  final DateTime dateTime;
  final bool isCounsellor;
  Booking({required this.nameCode, required this.reason, required this.dateTime, required this.isCounsellor});
}

class PeerPost {
  final String text;
  final List<String> tags;
  bool isApproved;
  int upvotes;
  PeerPost({required this.text, this.tags = const [], this.isApproved = false, this.upvotes = 0});
}

class ScreeningResult {
  final String tool;
  final int score;
  final String severity;
  final DateTime time;
  ScreeningResult({required this.tool, required this.score, required this.severity, required this.time});
}