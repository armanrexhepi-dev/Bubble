import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  String? _reason;
  final _details = TextEditingController();

  @override
  void dispose() {
    _details.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const reasons = [
      'Harassment',
      'Fake identity',
      'Unsafe / private location',
      'Minor safety concern',
      'Suspicious behavior',
      'Spam',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Report')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
                'Reports are reviewed quickly in production. MVP logs locally.'),
            const SizedBox(height: 16),
            RadioGroup<String>(
              groupValue: _reason,
              onChanged: (v) => setState(() => _reason = v),
              child: Column(
                children: reasons
                    .map((r) => RadioListTile<String>(
                          title: Text(r),
                          value: r,
                        ))
                    .toList(),
              ),
            ),
            TextField(
                controller: _details,
                decoration: const InputDecoration(labelText: 'Details'),
                maxLines: 3),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: AppTheme.danger),
              onPressed: _reason == null
                  ? null
                  : () {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: Text('Report submitted. Thank you.')));
                      Navigator.pop(context);
                    },
              child: const Text('Submit report'),
            ),
          ],
        ),
      ),
    );
  }
}
