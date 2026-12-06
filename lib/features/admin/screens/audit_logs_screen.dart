import 'package:flutter/material.dart';
import '../../../core/providers/app_state.dart';
import '../../../core/providers/language_provider.dart';
import '../../../core/providers/theme_provider.dart';

class AuditLogsScreen extends StatelessWidget {
  final AppState appState;
  final LanguageProvider lang;
  final ThemeProvider theme;
  final bool showAppBar;

  const AuditLogsScreen({
    super.key,
    required this.appState,
    required this.lang,
    required this.theme,
    this.showAppBar = true,
  });

  @override
  Widget build(BuildContext context) {
    final allLogs = <Map<String, dynamic>>[];
    for (final app in appState.applications) {
      for (final log in app.checkpointLogs) {
        allLogs.add({
          'referenceNumber': app.referenceNumber,
          'applicantName': app.applicantName,
          'barangay': app.barangay,
          'log': log,
        });
      }
    }

    allLogs.sort((a, b) => (b['log'].timestamp as DateTime)
        .compareTo(a['log'].timestamp as DateTime));

    final body = SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF0D5C75).withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: const Color(0xFF0D5C75).withValues(alpha: 0.2),
              ),
            ),
            child: Row(
              children: const [
                Icon(Icons.shield_outlined, color: Color(0xFF0D5C75), size: 24),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'RA 10173 Audit Trail: Every checkpoint update is logged with staff identity, office, and timestamp.',
                    style: TextStyle(fontSize: 12, color: Color(0xFF334155)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Audit Entries (${allLogs.length})',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          ...allLogs.map((entry) {
            final log = entry['log'];
            final ref = entry['referenceNumber'] as String;
            final name = entry['applicantName'] as String;
            final brgy = entry['barangay'] as String;
            final dt = log.timestamp as DateTime;

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color:
                                const Color(0xFF0D5C75).withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            ref,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0D5C75),
                            ),
                          ),
                        ),
                        Text(
                          '${dt.month}/${dt.day}/${dt.year} ${dt.hour}:${dt.minute.toString().padLeft(2, '0')}',
                          style:
                              TextStyle(fontSize: 11, color: Colors.grey[500]),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      log.statusName,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$name • Brgy. $brgy',
                      style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                    ),
                    const Divider(height: 16),
                    Text(
                      'Recorded by: ${log.recordedBy} (${log.office})',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF0D5C75),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      log.note,
                      style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );

    if (!showAppBar) return body;

    return Scaffold(
      appBar: AppBar(title: Text(lang.t('auditLogs'))),
      body: body,
    );
  }
}
