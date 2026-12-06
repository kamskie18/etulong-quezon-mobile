import 'package:flutter/material.dart';
import '../../../core/models/application.dart';
import '../../../core/providers/app_state.dart';
import '../../../core/providers/language_provider.dart';
import '../../../core/providers/theme_provider.dart';
import '../../../core/widgets/app_header.dart';
import '../../../core/widgets/stacked_stat_card.dart';
import '../../evaluation/sus_survey_screen.dart';
import '../../settings/settings_screen.dart';
import '../widgets/broadcast_notice_dialog.dart';
import 'audit_logs_screen.dart';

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
  int _currentIndex = 0;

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
    showDialog(
      context: context,
      builder: (_) => BroadcastNoticeDialog(
        onBroadcast: (title, message) async {
          await widget.appState.broadcastAnnouncement(title, message);
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Announcement broadcasted to constituents.'),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      _buildOverview(),
      AuditLogsScreen(
        appState: widget.appState,
        lang: widget.lang,
        theme: widget.theme,
        showAppBar: false,
      ),
      SettingsScreen(
        appState: widget.appState,
        lang: widget.lang,
        theme: widget.theme,
        showAppBar: false,
      ),
    ];

    return Scaffold(
      appBar: AppHeader(
        title: 'Admin Console',
        subtitle: widget.lang.t('municipalityHeader'),
        appState: widget.appState,
        lang: widget.lang,
        theme: widget.theme,
      ),
      body: screens[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (idx) => setState(() => _currentIndex = idx),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.dashboard_outlined),
            selectedIcon: const Icon(Icons.dashboard_rounded),
            label: widget.lang.t('adminOverview'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.history_edu_outlined),
            selectedIcon: const Icon(Icons.history_edu_rounded),
            label: widget.lang.t('auditLogs'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings_rounded),
            label: widget.lang.t('settings'),
          ),
        ],
      ),
    );
  }

  Widget _buildOverview() {
    final apps = widget.appState.visibleApplications;
    final totalCount = apps.length;
    final underReview = apps
        .where((a) =>
            a.status == ApplicationStatus.received ||
            a.status == ApplicationStatus.underReview)
        .length;
    final forVerification =
        apps.where((a) => a.status == ApplicationStatus.forVerification).length;
    final completedOrReady = apps
        .where((a) =>
            a.status == ApplicationStatus.readyForRelease ||
            a.status == ApplicationStatus.released)
        .length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF991B1B),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.admin_panel_settings_outlined,
                      color: Colors.white, size: 28),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Municipal Administrator & MIS',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                      Text(
                        widget.appState.currentUserName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),

          const Text(
            'Municipality-Wide Overview',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          StackedStatCard(
            title: 'Total Applications',
            count: totalCount,
            color: const Color(0xFF0D5C75),
            icon: Icons.folder_shared_outlined,
          ),
          const SizedBox(height: 10),
          StackedStatCard(
            title: widget.lang.t('underReview'),
            count: underReview,
            color: const Color(0xFFD97706),
            icon: Icons.find_in_page_outlined,
          ),
          const SizedBox(height: 10),
          StackedStatCard(
            title: widget.lang.t('forVerification'),
            count: forVerification,
            color: const Color(0xFF0284C7),
            icon: Icons.verified_user_outlined,
          ),
          const SizedBox(height: 10),
          StackedStatCard(
            title: 'Ready / Released',
            count: completedOrReady,
            color: const Color(0xFF15803D),
            icon: Icons.task_alt_rounded,
          ),
          const SizedBox(height: 24),

          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      const Text(
                        'SUS Usability Evaluation',
                        style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.bold),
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
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ),
                            Text(
                              '${widget.appState.susSubmissions.length} respondents',
                              style: TextStyle(
                                  fontSize: 12, color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      ),
                      OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(120, 44),
                        ),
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
                        child: const Text('Take SUS Test'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          ElevatedButton.icon(
            icon: const Icon(Icons.campaign_outlined),
            label: const Text('Broadcast Municipal Notice'),
            onPressed: _showBroadcastDialog,
          ),
          const SizedBox(height: 24),

          const Text(
            'Barangay Distribution',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ...[
            'Poblacion (Kiokong)',
            'Libertad',
            'Butong',
            'Salawagan',
          ].map((brgy) {
            final count = apps.where((a) => a.barangay == brgy).length;
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                child: Row(
                  children: [
                    const Icon(Icons.location_on_outlined,
                        size: 20, color: Color(0xFF0D5C75)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Barangay $brgy',
                        style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Text(
                      '$count',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0D5C75),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
