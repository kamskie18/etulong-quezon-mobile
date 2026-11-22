import 'package:flutter/material.dart';
import '../../providers/app_state.dart';
import '../../providers/language_provider.dart';
import '../../providers/theme_provider.dart';

class AuditLogsScreen extends StatelessWidget {
  final AppState appState;
  final LanguageProvider lang;
  final ThemeProvider theme;

  const AuditLogsScreen({
    super.key,
    required this.appState,
    required this.lang,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    // Collect all checkpoint logs across applications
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

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkpoint Audit Trail'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Compliance Header Note
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF0D5C75).withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF0D5C75).withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.shield_outlined,
                      color: Color(0xFF0D5C75), size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Data Privacy Act (RA 10173) & Role-Based Access Audit',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0D5C75),
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Every status transition in eTulong-Quezon is logged with the responsible staff member, office, and timestamp.',
                          style: TextStyle(fontSize: 11, color: Color(0xFF334155)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            Text(
              'Audit Entries (${allLogs.length}):',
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0D5C75).withOpacity(0.12),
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
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[500],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Stage: ${log.statusName}',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.person, size: 14, color: Colors.grey[600]),
                          const SizedBox(width: 4),
                          Text(
                            '$name (Brgy. $brgy)',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[700],
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 16),
                      Text(
                        'Recorded By: ${log.recordedBy}',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF0D5C75),
                        ),
                      ),
                      Text(
                        'Office: ${log.office}',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Remarks: ${log.note}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[800],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
