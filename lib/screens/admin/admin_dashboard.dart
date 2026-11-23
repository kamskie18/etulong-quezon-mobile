import 'package:flutter/material.dart';
import '../../models/application.dart';
import '../../providers/app_state.dart';
import '../../providers/language_provider.dart';
import '../../providers/theme_provider.dart';
import '../../widgets/app_header.dart';
import 'audit_logs_screen.dart';
import '../evaluation/sus_survey_screen.dart';
import '../settings/settings_screen.dart';

class AdminDashboard extends StatefulWidget {
  final AppState appState;
  final LanguageProvider lang;
  final ThemeProvider theme;

  const AdminDashboard({
    super.key,
    required this.appState,
    required this.lang,
    required this.theme,
  });

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  @override
  void initState() {
    super.initState();
    widget.appState.addListener(_onStateChange);
  }

  @override
  void dispose() {
    widget.appState.removeListener(_onStateChange);
    super.dispose();
  }

  void _onStateChange() {
    if (mounted) setState(() {});
  }

  void _showBroadcastDialog() {
    final titleController = TextEditingController(
      text: 'Municipal Assistance Disbursement Announcement',
    );
    final msgController = TextEditingController(
      text:
          'Pahibalo sa tanang aplikante sa Brgy. Poblacion ug Libertad: Ang pag-release sa ayuda ipahigayon karong Biyernes sa Municipal Gymnasium.',
    );

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: const [
            Icon(Icons.campaign, color: Color(0xFFC0392B)),
            SizedBox(width: 8),
            Text('Broadcast Announcement'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Broadcast announcement to all registered constituents in Quezon, Bukidnon:',
              style: TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Title / Subject'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: msgController,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Message Body (Cebuano/English)'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFC0392B),
              minimumSize: const Size(120, 42),
            ),
            onPressed: () {
              widget.appState.broadcastAnnouncement(
                titleController.text.trim(),
                msgController.text.trim(),
              );
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Announcement successfully broadcasted!'),
                  backgroundColor: Color(0xFFC0392B),
                ),
              );
            },
            child: const Text('Broadcast Now'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final apps = widget.appState.applications;
    final totalCount = apps.length;
    final underReview =
        apps.where((a) => a.status == ApplicationStatus.underReview).length;
    final forVerification =
        apps.where((a) => a.status == ApplicationStatus.forVerification).length;
    final readyForRelease =
        apps.where((a) => a.status == ApplicationStatus.readyForRelease).length;
    final released =
        apps.where((a) => a.status == ApplicationStatus.released).length;

    return Scaffold(
      appBar: AppHeader(
        title: 'Municipal Administrator Portal',
        subtitle: 'Quezon, Bukidnon • Oversight & System Control',
        appState: widget.appState,
        lang: widget.lang,
        theme: widget.theme,
        actions: [
          IconButton(
            tooltip: 'Settings / Role',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SettingsScreen(
                    appState: widget.appState,
                    lang: widget.lang,
                    theme: widget.theme,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Admin Profile Header
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF881337), Color(0xFFBE123C)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.admin_panel_settings,
                        color: Colors.white, size: 28),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Executive Oversight Console',
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                        Text(
                          widget.appState.currentUserName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'Office of the Municipal Administrator & MIS',
                          style: TextStyle(color: Colors.white70, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Metrics Summary Grid
            const Text(
              'Municipality-Wide Statistics',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildMetricTile(
                    'Total Applications',
                    '$totalCount',
                    Icons.folder_shared_outlined,
                    const Color(0xFF0D5C75),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildMetricTile(
                    'Under Review',
                    '$underReview',
                    Icons.find_in_page_outlined,
                    const Color(0xFFE67E22),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildMetricTile(
                    'For Verification',
                    '$forVerification',
                    Icons.verified_user_outlined,
                    const Color(0xFF0284C7),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildMetricTile(
                    'Ready / Released',
                    '${readyForRelease + released}',
                    Icons.task_alt,
                    const Color(0xFF16A34A),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Research Usability Evaluation (SUS) Section per Chapter 3.10
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).cardTheme.color,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF0D5C75).withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: const [
                          Icon(Icons.query_stats, color: Color(0xFF0D5C75)),
                          SizedBox(width: 8),
                          Text(
                            'Thesis Evaluation (SUS Usability)',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0D5C75),
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDCFCE7),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          widget.appState.averageSusRating,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF15803D),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${widget.appState.averageSusScore.toStringAsFixed(1)} / 100',
                              style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF0D5C75),
                              ),
                            ),
                            Text(
                              'Average System Usability Scale Score (${widget.appState.susSubmissions.length} respondents)',
                              style: TextStyle(
                                  fontSize: 11, color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      ),
                      OutlinedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => SusSurveyScreen(
                                appState: widget.appState,
                                lang: widget.lang,
                                theme: widget.theme,
                              ),
                            ),
                          );
                        },
                        child: const Text('Take / Test SUS',
                            style: TextStyle(fontSize: 12)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Admin Action Buttons
            const Text(
              'Administrative Tools & Audits',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const Icon(Icons.history_edu, color: Color(0xFF0D5C75)),
                title: const Text('View Checkpoint Audit Trail (Logs)'),
                subtitle: const Text(
                  'Review timestamps, staff entries, and verified stages per RA 10173.',
                  style: TextStyle(fontSize: 11),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AuditLogsScreen(
                        appState: widget.appState,
                        lang: widget.lang,
                        theme: widget.theme,
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            Card(
              child: ListTile(
                leading: const Icon(Icons.campaign_outlined,
                    color: Color(0xFFC0392B)),
                title: const Text('Broadcast Municipal Notice'),
                subtitle: const Text(
                  'Send official announcements and release schedules to constituents.',
                  style: TextStyle(fontSize: 11),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: _showBroadcastDialog,
              ),
            ),
            const SizedBox(height: 24),

            // Barangay Distribution Overview
            const Text(
              'Quezon, Bukidnon Barangay Intake Overview',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ...['Poblacion', 'Libertad', 'Butong', 'Salawagan'].map((brgy) {
              final count = apps.where((a) => a.barangay == brgy).length;
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardTheme.color,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.withOpacity(0.2)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined,
                            size: 18, color: Color(0xFF0D5C75)),
                        const SizedBox(width: 8),
                        Text(
                          'Barangay $brgy',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0D5C75).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '$count applications',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0D5C75),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricTile(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: color, size: 24),
              Text(
                value,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}
