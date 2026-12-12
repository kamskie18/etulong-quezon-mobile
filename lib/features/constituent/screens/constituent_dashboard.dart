import 'package:flutter/material.dart';

import '../../../core/models/application.dart';
import '../../../core/providers/app_state.dart';
import '../../../core/providers/language_provider.dart';
import '../../../core/providers/theme_provider.dart';
import '../../../core/widgets/app_header.dart';
import '../../../core/widgets/stacked_stat_card.dart';
import '../../settings/settings_screen.dart';
import '../widgets/application_summary_card.dart';
import 'application_tracking_screen.dart';
import 'assistance_categories_screen.dart';
import 'disbursement_schedule_screen.dart';
import 'faq_screen.dart';
import 'notifications_screen.dart';
import 'requirements_guidance_screen.dart';

class ConstituentDashboard extends StatefulWidget {
  final AppState appState;
  final LanguageProvider lang;
  final ThemeProvider theme;

  const ConstituentDashboard({
    super.key,
    required this.appState,
    required this.lang,
    required this.theme,
  });

  @override
  State<ConstituentDashboard> createState() => _ConstituentDashboardState();
}

class _ConstituentDashboardState extends State<ConstituentDashboard> {
  int _currentIndex = 0;
  final List<int> _tabHistory = [];
  bool _showFullBarangay = false;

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

  @override
  Widget build(BuildContext context) {
    final unreadCount = widget.appState.notifications
        .where((n) => !n.isRead)
        .length;

    final screens = [
      _buildHomeView(),
      _buildApplicationsListView(),
      NotificationsScreen(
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

    return PopScope<void>(
      canPop: _tabHistory.isEmpty,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && _tabHistory.isNotEmpty) {
          setState(() => _currentIndex = _tabHistory.removeLast());
        }
      },
      child: Scaffold(
        appBar: AppHeader(
          title: widget.lang.t('appName'),
          subtitle:
              '${widget.lang.t('municipalityHeader')} • ${widget.lang.t('officeHeader')}',
          appState: widget.appState,
          lang: widget.lang,
          theme: widget.theme,
        ),
        body: screens[_currentIndex],
        bottomNavigationBar: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (idx) {
            if (idx == _currentIndex) return;
            setState(() {
              _tabHistory.add(_currentIndex);
              _currentIndex = idx;
            });
          },
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: const Icon(Icons.home_rounded),
              label: widget.lang.t('home'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.description_outlined),
              selectedIcon: const Icon(Icons.description_rounded),
              label: widget.lang.t('applications'),
            ),
            NavigationDestination(
              icon: Badge(
                isLabelVisible: unreadCount > 0,
                label: Text('$unreadCount'),
                child: const Icon(Icons.notifications_outlined),
              ),
              selectedIcon: const Icon(Icons.notifications_rounded),
              label: widget.lang.t('updates'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.settings_outlined),
              selectedIcon: const Icon(Icons.settings_rounded),
              label: widget.lang.t('settings'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeView() {
    final apps = widget.appState.visibleApplications;
    final underReviewCount = apps
        .where(
          (a) =>
              a.status == ApplicationStatus.received ||
              a.status == ApplicationStatus.underReview,
        )
        .length;
    final forVerificationCount = apps
        .where((a) => a.status == ApplicationStatus.forVerification)
        .length;
    final readyCount = apps
        .where((a) => a.status == ApplicationStatus.readyForRelease)
        .length;
    final releasedCount = apps
        .where((a) => a.status == ApplicationStatus.released)
        .length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildGreetingBanner(),
          const SizedBox(height: 24),

          Text(
            widget.lang.t('applicationOverview'),
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          StackedStatCard(
            title: widget.lang.t('underReview'),
            subtitle: widget.lang.t('received'),
            count: underReviewCount,
            color: const Color(0xFFD97706),
            icon: Icons.find_in_page_outlined,
            onTap: () => setState(() => _currentIndex = 1),
          ),
          const SizedBox(height: 10),
          StackedStatCard(
            title: widget.lang.t('forVerification'),
            count: forVerificationCount,
            color: const Color(0xFF0284C7),
            icon: Icons.verified_user_outlined,
            onTap: () => setState(() => _currentIndex = 1),
          ),
          const SizedBox(height: 10),
          StackedStatCard(
            title: widget.lang.t('readyForRelease'),
            count: readyCount,
            color: const Color(0xFF15803D),
            icon: Icons.check_circle_outline_rounded,
            onTap: () => setState(() => _currentIndex = 1),
          ),
          const SizedBox(height: 10),
          StackedStatCard(
            title: widget.lang.t('released'),
            count: releasedCount,
            color: const Color(0xFF0F766E),
            icon: Icons.task_alt_rounded,
            onTap: () => setState(() => _currentIndex = 1),
          ),
          const SizedBox(height: 26),

          Text(
            widget.lang.t('quickServices'),
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _buildServiceRow(
            icon: Icons.search_rounded,
            title: widget.lang.t('trackStatus'),
            color: const Color(0xFF0D5C75),
            onTap: () => _push(
              ApplicationTrackingScreen(
                appState: widget.appState,
                lang: widget.lang,
                theme: widget.theme,
              ),
            ),
          ),
          const SizedBox(height: 10),
          _buildServiceRow(
            icon: Icons.add_circle_outline_rounded,
            title: widget.lang.t('applyNow'),
            color: const Color(0xFF15803D),
            onTap: () => _push(
              AssistanceCategoriesScreen(
                appState: widget.appState,
                lang: widget.lang,
                theme: widget.theme,
              ),
            ),
          ),
          const SizedBox(height: 10),
          _buildServiceRow(
            icon: Icons.checklist_rtl_rounded,
            title: widget.lang.t('requirementsTitle'),
            color: const Color(0xFFD97706),
            onTap: () => _push(
              RequirementsGuidanceScreen(
                lang: widget.lang,
                theme: widget.theme,
              ),
            ),
          ),
          const SizedBox(height: 10),
          _buildServiceRow(
            icon: Icons.calendar_month_outlined,
            title: widget.lang.t('payoutSchedule'),
            color: const Color(0xFF0284C7),
            onTap: () => _push(
              DisbursementScheduleScreen(
                lang: widget.lang,
                theme: widget.theme,
              ),
            ),
          ),
          const SizedBox(height: 10),
          _buildServiceRow(
            icon: Icons.help_outline_rounded,
            title: widget.lang.t('faqsTitle'),
            color: const Color(0xFF6D28D9),
            onTap: () =>
                _push(FaqScreen(lang: widget.lang, theme: widget.theme)),
          ),
          const SizedBox(height: 26),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  widget.lang.t('recentApplications'),
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => setState(() => _currentIndex = 1),
                child: Text(widget.lang.t('viewAll')),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (apps.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Center(
                  child: Text(widget.lang.t('noApplicationsFound')),
                ),
              ),
            )
          else
            ...apps
                .take(3)
                .map(
                  (app) => ApplicationSummaryCard(
                    application: app,
                    lang: widget.lang,
                    onTap: () => _push(
                      ApplicationTrackingScreen(
                        appState: widget.appState,
                        lang: widget.lang,
                        theme: widget.theme,
                        initialReference: app.referenceNumber,
                      ),
                    ),
                  ),
                ),
        ],
      ),
    );
  }

  Widget _buildApplicationsListView() {
    final apps = widget.appState.visibleApplications;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  widget.lang.t('applications'),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(0, 42),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                ),
                icon: const Icon(Icons.search, size: 18),
                label: Text(widget.lang.t('trackButton')),
                onPressed: () => _push(
                  ApplicationTrackingScreen(
                    appState: widget.appState,
                    lang: widget.lang,
                    theme: widget.theme,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (apps.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: Text(widget.lang.t('noApplicationsFound')),
              ),
            )
          else
            ...apps.map(
              (app) => ApplicationSummaryCard(
                application: app,
                lang: widget.lang,
                onTap: () => _push(
                  ApplicationTrackingScreen(
                    appState: widget.appState,
                    lang: widget.lang,
                    theme: widget.theme,
                    initialReference: app.referenceNumber,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildGreetingBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF0D5C75),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${widget.lang.t('hello')},',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Semantics(
                button: true,
                expanded: _showFullBarangay,
                label: 'Barangay ${widget.appState.currentUserBarangay}',
                hint: _showFullBarangay
                    ? 'Tap to show less'
                    : 'Tap to show the full barangay name',
                child: InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () =>
                      setState(() => _showFullBarangay = !_showFullBarangay),
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 190),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            'Brgy. ${widget.appState.currentUserBarangay}',
                            maxLines: _showFullBarangay ? 3 : 1,
                            overflow: _showFullBarangay
                                ? TextOverflow.visible
                                : TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          _showFullBarangay
                              ? Icons.expand_less
                              : Icons.expand_more,
                          color: Colors.white,
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            widget.appState.currentUserName,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceRow({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: Colors.grey[500]),
            ],
          ),
        ),
      ),
    );
  }

  void _push(Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }
}
