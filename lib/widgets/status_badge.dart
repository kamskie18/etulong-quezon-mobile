import 'package:flutter/material.dart';
import '../models/application.dart';

class StatusBadge extends StatelessWidget {
  final ApplicationStatus status;
  final String langCode;
  final bool isLarge;

  const StatusBadge({
    super.key,
    required this.status,
    required this.langCode,
    this.isLarge = false,
  });

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    IconData icon;

    switch (status) {
      case ApplicationStatus.received:
        bg = const Color(0xFFE2E8F0);
        fg = const Color(0xFF475569);
        icon = Icons.inbox_outlined;
        break;
      case ApplicationStatus.underReview:
        bg = const Color(0xFFFEF3C7);
        fg = const Color(0xFFB45309);
        icon = Icons.find_in_page_outlined;
        break;
      case ApplicationStatus.forVerification:
        bg = const Color(0xFFE0F2FE);
        fg = const Color(0xFF0369A1);
        icon = Icons.verified_user_outlined;
        break;
      case ApplicationStatus.readyForRelease:
        bg = const Color(0xFFDCFCE7);
        fg = const Color(0xFF15803D);
        icon = Icons.check_circle_outline;
        break;
      case ApplicationStatus.released:
        bg = const Color(0xFFD1FAE5);
        fg = const Color(0xFF065F46);
        icon = Icons.task_alt;
        break;
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isLarge ? 16 : 12,
        vertical: isLarge ? 8 : 6,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: fg.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: isLarge ? 18 : 14, color: fg),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              status.label(langCode),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: fg,
                fontSize: isLarge ? 14 : 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
