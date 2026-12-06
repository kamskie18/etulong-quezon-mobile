import 'package:flutter/material.dart';
import '../../../core/models/notification_item.dart';
import '../../../core/providers/app_state.dart';
import '../../../core/providers/language_provider.dart';
import '../../../core/providers/theme_provider.dart';
import '../screens/application_tracking_screen.dart';

/// Modal bottom sheet showing full notification details when a user taps a brief notification item.
class NotificationDetailSheet extends StatelessWidget {
  final NotificationItem item;
  final AppState appState;
  final LanguageProvider lang;
  final ThemeProvider theme;

  const NotificationDetailSheet({
    super.key,
    required this.item,
    required this.appState,
    required this.lang,
    required this.theme,
  });

  static void show(
    BuildContext context, {
    required NotificationItem item,
    required AppState appState,
    required LanguageProvider lang,
    required ThemeProvider theme,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => NotificationDetailSheet(
        item: item,
        appState: appState,
        lang: lang,
        theme: theme,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;
    final linkedApp = item.referenceNumber.startsWith('TQ-')
        ? appState.findByReference(item.referenceNumber)
        : null;
    final dt = item.timestamp;
    final formattedTime =
        '${dt.month}/${dt.day}/${dt.year} ${dt.hour}:${dt.minute.toString().padLeft(2, '0')}';

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[400],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: primaryColor.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    item.isSmsSimulated
                        ? Icons.sms_outlined
                        : Icons.campaign_outlined,
                    color: primaryColor,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${item.referenceNumber} • $formattedTime',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            Text(
              item.message,
              style: const TextStyle(fontSize: 15, height: 1.5),
            ),
            const SizedBox(height: 24),
            if (linkedApp != null) ...[
              ElevatedButton.icon(
                icon: const Icon(Icons.track_changes_outlined),
                label: Text(lang.t('trackStatus')),
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ApplicationTrackingScreen(
                        appState: appState,
                        lang: lang,
                        theme: theme,
                        initialReference: linkedApp.referenceNumber,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 10),
            ],
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        ),
      ),
    );
  }
}
