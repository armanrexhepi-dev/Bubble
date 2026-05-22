import 'package:flutter/material.dart';

class ReservationRequestScreen extends StatefulWidget {
  const ReservationRequestScreen({super.key, required this.businessName});

  final String businessName;

  @override
  State<ReservationRequestScreen> createState() =>
      _ReservationRequestScreenState();
}

class _ReservationRequestScreenState extends State<ReservationRequestScreen> {
  int _guests = 2;
  String _time = '19:00';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reservation')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Reserve at ${widget.businessName}',
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            ListTile(
                title: const Text('Guests'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                        onPressed: () => setState(
                            () => _guests = (_guests - 1).clamp(1, 12)),
                        icon: const Icon(Icons.remove)),
                    Text('$_guests'),
                    IconButton(
                        onPressed: () => setState(() => _guests++),
                        icon: const Icon(Icons.add)),
                  ],
                )),
            ListTile(
              title: const Text('Time'),
              trailing: DropdownButton<String>(
                value: _time,
                items: ['18:00', '19:00', '20:00', '21:00']
                    .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                    .toList(),
                onChanged: (v) => setState(() => _time = v!),
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text(
                          'Request sent — business will accept or reject (mock)'),
                      behavior: SnackBarBehavior.floating),
                );
                Navigator.pop(context);
              },
              child: const Text('Send reservation request'),
            ),
          ],
        ),
      ),
    );
  }
}
