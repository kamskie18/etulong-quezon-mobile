import 'package:flutter/material.dart';
import '../../../core/models/application.dart';
import '../../../core/providers/language_provider.dart';

/// Confirmation dialog for sequential step-by-step staff status advancement.
class AdvanceStageDialog extends StatefulWidget {
  final AssistanceApplication application;
  final ApplicationStatus nextStage;
  final LanguageProvider lang;
  final Future<void> Function(String note) onConfirm;

  const AdvanceStageDialog({
    super.key,
    required this.application,
    required this.nextStage,
    required this.lang,
    required this.onConfirm,
  });

  @override
  State<AdvanceStageDialog> createState() => _AdvanceStageDialogState();
}

class _AdvanceStageDialogState extends State<AdvanceStageDialog> {
  late final TextEditingController _noteController;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _noteController = TextEditingController(
      text:
          'Verified and advanced to ${widget.nextStage.label('en')} by staff.',
    );
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(widget.lang.t('advanceNextStage')),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.application.referenceNumber,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: primaryColor.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${widget.lang.t('stepLabel')} ${widget.application.status.stepIndex}: ${widget.application.status.label(widget.lang.langCode)}',
                    style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Icon(Icons.arrow_downward_rounded,
                        size: 18, color: primaryColor),
                  ),
                  Text(
                    '${widget.lang.t('stepLabel')} ${widget.nextStage.stepIndex}: ${widget.nextStage.label(widget.lang.langCode)}',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Checkpoint Note:',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            TextField(
              controller: _noteController,
              maxLines: 2,
              decoration: const InputDecoration(hintText: 'Enter remarks...'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(minimumSize: const Size(120, 44)),
          onPressed: _saving
              ? null
              : () async {
                  setState(() => _saving = true);
                  await widget.onConfirm(_noteController.text.trim());
                  if (context.mounted) Navigator.pop(context);
                },
          child: const Text('Confirm'),
        ),
      ],
    );
  }
}
