import 'package:flutter/material.dart';
import '../../providers/app_state.dart';
import '../../providers/language_provider.dart';
import '../../providers/theme_provider.dart';
import 'application_tracking_screen.dart';

class NotificationsScreen extends StatelessWidget {
  final AppState appState;
  final LanguageProvider lang;
  final ThemeProvider theme;

  const NotificationsScreen({
    super.key,
    required this.appState,
    required this.lang,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final notifs = appState.notifications;

    return Scaffold(
      appBar: AppBar(
        title: Text(lang.t('notifications')),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Disclaimer Banner from Presentation Slide 4 & 6
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF0D5C75).withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF0D5C75).withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.sms_outlined, color: Color(0xFF0D5C75), size: 26),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Simulated SMS Notifications',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0D5C75),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Kini nga mga mensahe nagpakita kung unsa ang madawat sa mga lumulupyo pinaagi sa text message kon mag-usab ang kahimtang sa ayuda.',
                          style: TextStyle(fontSize: 11, color: Colors.grey[700]),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            if (notifs.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: Text(
                    'Walay mga bag-ong pahibalo sa pagkakaron.',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ),
              )
            else
              ...notifs.map((item) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      appState.markNotificationRead(item.id);
                      if (item.referenceNumber.startsWith('TQ-')) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (ctx) => ApplicationTrackingScreen(
                              appState: appState,
                              lang: lang,
                              theme: theme,
                              initialReference: item.referenceNumber,
                            ),
                          ),
                        );
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: item.isRead
                                  ? Colors.grey.withOpacity(0.12)
                                  : const Color(0xFF0D5C75).withOpacity(0.12),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              item.isSmsSimulated
                                  ? Icons.sms
                                  : Icons.notifications_active,
                              color: item.isRead
                                  ? Colors.grey[600]
                                  : const Color(0xFF0D5C75),
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        item.title,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: item.isRead
                                              ? FontWeight.w600
                                              : FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      _formatTime(item.timestamp),
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Colors.grey[500],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  item.message,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey[700],
                                    height: 1.35,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: Colors.grey.withOpacity(0.15),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        item.referenceNumber,
                                        style: const TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    const Spacer(),
                                    if (!item.isRead)
                                      Container(
                                        width: 8,
                                        height: 8,
                                        decoration: const BoxDecoration(
                                          color: Color(0xFF0D5C75),
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime dt) {
    final now = DateTime.now();
    final diff = now.difference(dt);
    if (diff.inMinutes < 60) {
      return '${diff.inMinutes}m ago';
    } else if (diff.inHours < 24) {
      return '${diff.inHours}h ago';
    } else {
      return '${dt.month}/${dt.day}';
    }
  }
}
