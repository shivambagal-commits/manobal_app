import 'package:flutter/material.dart';
import 'package:mental/models/demo_state.dart';
import 'package:url_launcher/url_launcher.dart';

// This is a placeholder class, assuming it exists in a separate file.
// If your DemoState is defined in another file, you should not have this here.
// class Booking { ... }

class BookingTab extends StatefulWidget {
  final DemoState state;
  const BookingTab({super.key, required this.state});
  @override
  State<BookingTab> createState() => _BookingTabState();
}

class _BookingTabState extends State<BookingTab> {
  final nameCode = TextEditingController(text: 'S-');
  final reason = TextEditingController();
  DateTime? dateTime;
  bool counsellor = true;

  @override
  void dispose() {
    nameCode.dispose();
    reason.dispose();
    super.dispose();
  }

  Future<void> _pickDateTime() async {
    final d = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 60)),
      initialDate: DateTime.now().add(const Duration(days: 1)),
    );
    if (d == null) return;
    if (!mounted) return;
    final t = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 10, minute: 0),
    );
    if (t == null) return;
    setState(() => dateTime = DateTime(d.year, d.month, d.day, t.hour, t.minute));
  }
  
  void _submitRequest() {
    if (nameCode.text.trim().isEmpty || reason.text.trim().isEmpty || dateTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill out all fields before submitting.')),
      );
      return;
    }

    // The type cast `as Booking` is removed here.
    widget.state.bookings.add(Booking(
      nameCode: nameCode.text.trim(),
      reason: reason.text.trim(),
      dateTime: dateTime!,
      isCounsellor: counsellor,
    ));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Booking request submitted successfully!')),
    );

    // Reset the form
    setState(() {
      reason.clear();
      dateTime = null;
      counsellor = true;
    });
  }

  void _cancelBooking(Booking booking) {
    setState(() {
      widget.state.bookings.remove(booking);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Booking cancelled.')),
    );
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber.replaceAll(RegExp(r'[^0-9+]'), ''),
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open dialer for $phoneNumber')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Confidential Booking',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 16),
        // Booking Form Fields
        Card(
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: nameCode,
                  decoration: const InputDecoration(labelText: 'Name/Roll No'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: reason,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'What would you like help with?'),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Text('Type: ', style: TextStyle(fontWeight: FontWeight.w500)),
                    const SizedBox(width: 8),
                    _buildChoiceChip(context, 'Counsellor', true),
                    const SizedBox(width: 8),
                    _buildChoiceChip(context, 'Helpline callback', false),
                  ],
                ),
                const SizedBox(height: 16),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    dateTime == null ? 'Preferred date & time' : 'Date: ${dateTime!.toLocal().toString().substring(0, 16)}',
                  ),
                  trailing: const Icon(Icons.calendar_month),
                  onTap: _pickDateTime,
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  icon: const Icon(Icons.lock_outline),
                  label: const Text('Submit Request'),
                  onPressed: _submitRequest,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        // Your Requests Section
        if (widget.state.bookings.isNotEmpty)
          Card(
            elevation: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(title: Text('Your Requests', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold))),
                const Divider(height: 1),
                for (final b in widget.state.bookings.reversed)
                  _buildBookingListTile(b),
              ],
            ),
          ),
        const SizedBox(height: 24),
        // Quick Contact Section
        _buildQuickContactCard(context),
      ],
    );
  }

  Widget _buildChoiceChip(BuildContext context, String label, bool value) {
    return ChoiceChip(
      label: Text(label),
      selected: counsellor == value,
      onSelected: (_) => setState(() => counsellor = value),
      selectedColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
      backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      side: counsellor == value
          ? BorderSide(color: Theme.of(context).colorScheme.primary, width: 2)
          : BorderSide.none,
    );
  }

  Widget _buildBookingListTile(dynamic b) {
    final booking = b as Booking;
    return ListTile(
      leading: Icon(Icons.event_available, color: Theme.of(context).colorScheme.primary),
      title: Text(booking.isCounsellor ? 'Counsellor' : 'Helpline', style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: Text('${booking.dateTime.toLocal().toString().substring(0, 16)}\n${booking.reason}'),
      isThreeLine: true,
      trailing: IconButton(
        icon: const Icon(Icons.delete_outline, color: Colors.red),
        onPressed: () => _cancelBooking(booking),
      ),
    );
  }

  Widget _buildQuickContactCard(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.call_end, color: Colors.red[700]),
                const SizedBox(width: 8),
                Text('Quick Contact', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'Need to talk now? Call the helpline directly.',
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 12),
            Center(
              child: ElevatedButton.icon(
                // onPressed: () => _makePhoneCall('+91-9879567423'), // Dummy helpline number
                onPressed: () => _makePhoneCall('+91-8623870174'), 
                icon: const Icon(Icons.phone),
                label: const Text('Call Helpline'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red[700],
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}