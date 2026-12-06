import 'package:flutter/material.dart';
import '../../../core/models/application.dart';

/// Single document verification row used in StaffApplicationDetail.
class DocumentChecklistTile extends StatelessWidget {
  final DocumentItem document;
  final VoidCallback onInspect;
  final ValueChanged<bool> onToggleVerified;

  const DocumentChecklistTile({
    super.key,
    required this.document,
    required this.onInspect,
    required this.onToggleVerified,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onInspect,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Icon(
                document.isVerifiedByStaff
                    ? Icons.check_circle
                    : Icons.radio_button_unchecked,
                color:
                    document.isVerifiedByStaff ? Colors.green : Colors.grey[400],
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      document.name,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      document.remarks?.isNotEmpty == true
                          ? document.remarks!
                          : (document.isVerifiedByStaff
                              ? 'Verified'
                              : 'Tap to inspect'),
                      style: TextStyle(
                        fontSize: 12,
                        color: document.isVerifiedByStaff
                            ? Colors.green[700]
                            : Colors.orange[800],
                      ),
                    ),
                  ],
                ),
              ),
              Switch(
                value: document.isVerifiedByStaff,
                onChanged: onToggleVerified,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
