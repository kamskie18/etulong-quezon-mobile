import 'package:flutter/material.dart';

/// Broadcast municipal announcement dialog used in AdminDashboard.
class BroadcastNoticeDialog extends StatefulWidget {
  final Future<void> Function(String title, String message) onBroadcast;

  const BroadcastNoticeDialog({super.key, required this.onBroadcast});

  @override
  State<BroadcastNoticeDialog> createState() => _BroadcastNoticeDialogState();
}

class _BroadcastNoticeDialogState extends State<BroadcastNoticeDialog> {
  late final TextEditingController _titleController;
  late final TextEditingController _msgController;
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: 'Municipal Assistance Disbursement Notice',
    );
    _msgController = TextEditingController(
      text:
          'Pahibalo sa tanang aplikante sa Quezon, Bukidnon: Ang pag-release sa ayuda ipahigayon karong Biyernes sa Municipal Gymnasium.',
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _msgController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Text('Broadcast Notice'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Subject'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _msgController,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Message'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _sending ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(minimumSize: const Size(120, 44)),
          onPressed: _sending
              ? null
              : () async {
                  setState(() => _sending = true);
                  await widget.onBroadcast(
                    _titleController.text.trim(),
                    _msgController.text.trim(),
                  );
                  if (context.mounted) Navigator.pop(context);
                },
          child: const Text('Broadcast'),
        ),
      ],
    );
  }
}
