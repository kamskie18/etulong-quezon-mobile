import 'package:flutter/material.dart';
import '../../models/application.dart';
import '../../providers/app_state.dart';
import '../../providers/language_provider.dart';
import '../../providers/theme_provider.dart';
import '../../widgets/app_header.dart';
import '../../widgets/status_badge.dart';
import 'assistance_categories_screen.dart';
import 'requirements_guidance_screen.dart';
import 'application_tracking_screen.dart';
import 'notifications_screen.dart';
import 'faq_screen.dart';
import 'ai_faq_chat_screen.dart';
import 'disbursement_schedule_screen.dart';
import '../settings/settings_screen.dart';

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
    final screens = [
      _buildHomeView(),
      _buildApplicationsListView(),
      NotificationsScreen(
        appState: widget.appState,
        lang: widget.lang,
        theme: widget.theme,
      ),
      SettingsScreen(
        appState: widget.appState,
        lang: widget.lang,
        theme: widget.theme,
      ),
    ];

    return Scaffold(
      appBar: AppHeader(
        title: widget.lang.t('appName'),
        subtitle: '${widget.lang.t('municipalityHeader')} • ${widget.lang.t('officeHeader')}',
        appState: widget.appState,
        lang: widget.lang,
        theme: widget.theme,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined),
                onPressed: () {
                  setState(() => _currentIndex = 2);
                },
              ),
              if (widget.appState.notifications.any((n) => !n.isRead))
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: Colors.redAccent,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: screens[_currentIndex],
      floatingActionButton: _currentIndex == 0
          ? FloatingActionButton.extended(
              backgroundColor: const Color(0xFF0D5C75),
              foregroundColor: Colors.white,
              icon: const Icon(Icons.smart_toy_outlined),
              label: const Text('Ask AI',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (ctx) => AiFaqChatScreen(
                      appState: widget.appState,
                      lang: widget.lang,
                      theme: widget.theme,
                    ),
                  ),
                );
              },
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (idx) {
          setState(() => _currentIndex = idx);
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: widget.lang.t('dashboard'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.description_outlined),
            selectedIcon: const Icon(Icons.description),
            label: widget.lang.t('applications'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.notifications_outlined),
            selectedIcon: const Icon(Icons.notifications),
            label: widget.lang.t('notifications'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings),
            label: widget.lang.t('profile'),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeView() {
    final apps = widget.appState.applications;
    final underReviewCount =
        apps.where((a) => a.status == ApplicationStatus.underReview).length;
    final forVerificationCount =
        apps.where((a) => a.status == ApplicationStatus.forVerification).length;
    final readyOrApprovedCount =
        apps.where((a) => a.status == ApplicationStatus.readyForRelease).length;
    final releasedCount =
        apps.where((a) => a.status == ApplicationStatus.released).length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Greeting Card (Matches Presentation Slide 3)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0D5C75), Color(0xFF148899)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0D5C75).withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${widget.lang.t('hello')},',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'Brgy. ${widget.appState.currentUserBarangay}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  widget.appState.currentUserName,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline, color: Colors.white, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Office of Barangay Affairs: Assistance applications are processed per municipal validation guidelines.',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white.withOpacity(0.95),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),

          // Application Overview Counter (Slide 3)
          Text(
            widget.lang.t('applicationOverview'),
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildCounterCard(
                  title: widget.lang.t('underReview'),
                  count: underReviewCount,
                  color: const Color(0xFFE67E22),
                  icon: Icons.find_in_page_outlined,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildCounterCard(
                  title: widget.lang.t('forVerification'),
                  count: forVerificationCount,
                  color: const Color(0xFF0369A1),
                  icon: Icons.verified_user_outlined,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildCounterCard(
                  title: widget.lang.t('approved'),
                  count: readyOrApprovedCount,
                  color: const Color(0xFF15803D),
                  icon: Icons.check_circle_outline,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildCounterCard(
                  title: widget.lang.t('released'),
                  count: releasedCount,
                  color: const Color(0xFF065F46),
                  icon: Icons.task_alt,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Quick Action Cards
          Text(
            'Quick Actions / Pangunahing Aksyon:',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildActionTile(
                  icon: Icons.add_circle_outline,
                  title: widget.lang.t('applyNow'),
                  color: const Color(0xFF0D5C75),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (ctx) => AssistanceCategoriesScreen(
                          appState: widget.appState,
                          lang: widget.lang,
                          theme: widget.theme,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildActionTile(
                  icon: Icons.search,
                  title: widget.lang.t('trackStatus'),
                  color: const Color(0xFF148899),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (ctx) => ApplicationTrackingScreen(
                          appState: widget.appState,
                          lang: widget.lang,
                          theme: widget.theme,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildActionTile(
                  icon: Icons.checklist_rtl_rounded,
                  title: widget.lang.t('requirementsTitle'),
                  color: const Color(0xFFE67E22),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (ctx) => RequirementsGuidanceScreen(
                          lang: widget.lang,
                          theme: widget.theme,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildActionTile(
                  icon: Icons.help_outline_rounded,
                  title: widget.lang.t('faqsTitle'),
                  color: const Color(0xFF6B21A8),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (ctx) => FaqScreen(
                          lang: widget.lang,
                          theme: widget.theme,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildActionTile(
                  icon: Icons.calendar_month_outlined,
                  title: 'Payout Schedule',
                  color: const Color(0xFF0369A1),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (ctx) => DisbursementScheduleScreen(
                          lang: widget.lang,
                          theme: widget.theme,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildActionTile(
                  icon: Icons.smart_toy_outlined,
                  title: 'Chat with AI Assistant',
                  color: const Color(0xFF0D5C75),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (ctx) => AiFaqChatScreen(
                          appState: widget.appState,
                          lang: widget.lang,
                          theme: widget.theme,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Recent Applications (Slide 3)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.lang.t('recentApplications'),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () => setState(() => _currentIndex = 1),
                child: const Text('View All'),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ...apps.take(3).map((app) => _buildApplicationCard(app)),
        ],
      ),
    );
  }

  Widget _buildApplicationsListView() {
    final apps = widget.appState.applications;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.lang.t('applications'),
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            'Official application records logged in eTulong-Quezon.',
            style: TextStyle(fontSize: 13, color: Colors.grey[600]),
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
            ...apps.map((app) => _buildApplicationCard(app)),
        ],
      ),
    );
  }

  Widget _buildCounterCard({
    required String title,
    required int count,
    required Color color,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.18)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$count',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionTile({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildApplicationCard(AssistanceApplication app) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (ctx) => ApplicationTrackingScreen(
                appState: widget.appState,
                lang: widget.lang,
                theme: widget.theme,
                initialReference: app.referenceNumber,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    app.referenceNumber,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  StatusBadge(
                    status: app.status,
                    langCode: widget.lang.langCode,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                app.assistanceType.title(widget.lang.langCode),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(Icons.person, size: 14, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    app.applicantName,
                    style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                  ),
                  const SizedBox(width: 12),
                  Icon(Icons.location_on, size: 14, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    'Brgy. ${app.barangay}',
                    style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                  ),
                ],
              ),
              const Divider(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Submitted: ${_formatDate(app.dateSubmitted)}',
                    style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                  ),
                  const Row(
                    children: [
                      Text(
                        'View Timeline',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0D5C75),
                        ),
                      ),
                      Icon(
                        Icons.chevron_right,
                        size: 16,
                        color: Color(0xFF0D5C75),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime dt) {
    return '${dt.month}/${dt.day}/${dt.year}';
  }
}
