import 'package:flutter/material.dart';

import '../../../core/models/application.dart';
import '../../../core/providers/app_state.dart';
import '../../../core/providers/language_provider.dart';
import '../../../core/providers/theme_provider.dart';
import '../../../core/widgets/app_header.dart';
import '../../../core/widgets/status_badge.dart';
import 'staff_application_detail.dart';
import 'ocr_scanner_skeleton.dart';
import '../../settings/settings_screen.dart';

class StaffDashboard extends StatefulWidget {
  final AppState appState;
  final LanguageProvider lang;
  final ThemeProvider theme;

  const StaffDashboard({
    super.key,
    required this.appState,
    required this.lang,
    required this.theme,
  });

  @override
  State<StaffDashboard> createState() => _StaffDashboardState();
}

class _StaffDashboardState extends State<StaffDashboard> {
  int _currentIndex = 0;
  final List<int> _tabHistory = [];
  ApplicationStatus? _filterStatus;
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    widget.appState.addListener(_onStateChange);
  }

  @override
  void dispose() {
    widget.appState.removeListener(_onStateChange);
    _searchController.dispose();
    super.dispose();
  }

  void _onStateChange() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      _buildQueueView(),
      OcrScannerSkeleton(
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
          title: widget.lang.t('officeHeader'),
          subtitle: widget.lang.t('municipalityHeader'),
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
              icon: const Icon(Icons.assignment_outlined),
              selectedIcon: const Icon(Icons.assignment_rounded),
              label: widget.lang.t('staffQueue'),
            ),
            NavigationDestination(
              icon: const Icon(Icons.document_scanner_outlined),
              selectedIcon: const Icon(Icons.document_scanner_rounded),
              label: widget.lang.t('scanner'),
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

  Widget _buildQueueView() {
    final allApps = widget.appState.visibleApplications;
    final filteredApps = allApps.where((app) {
      final matchesStatus =
          _filterStatus == null || app.status == _filterStatus;
      final q = _searchQuery.toLowerCase();
      final matchesQuery =
          q.isEmpty ||
          app.referenceNumber.toLowerCase().contains(q) ||
          app.applicantName.toLowerCase().contains(q) ||
          app.barangay.toLowerCase().contains(q);
      return matchesStatus && matchesQuery;
    }).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Staff Profile Card
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF0D5C75),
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
                  child: const Icon(
                    Icons.badge_outlined,
                    color: Colors.white,
                    size: 26,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Staff Intake & Verification',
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
          const SizedBox(height: 18),

          // Search Bar
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search),
              hintText: 'Search reference, name, or barangay...',
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      },
                    )
                  : null,
            ),
            onChanged: (val) {
              setState(() => _searchQuery = val.trim());
            },
          ),
          const SizedBox(height: 14),

          // Status Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ChoiceChip(
                  label: Text('All (${allApps.length})'),
                  selected: _filterStatus == null,
                  selectedColor: const Color(0xFF0D5C75),
                  labelStyle: TextStyle(
                    color: _filterStatus == null ? Colors.white : null,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (val) {
                    if (val) setState(() => _filterStatus = null);
                  },
                ),
                const SizedBox(width: 8),
                ...ApplicationStatus.values.map((st) {
                  final isSel = _filterStatus == st;
                  final count = allApps.where((a) => a.status == st).length;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text('${st.label(widget.lang.langCode)} ($count)'),
                      selected: isSel,
                      selectedColor: const Color(0xFF0D5C75),
                      labelStyle: TextStyle(
                        color: isSel ? Colors.white : null,
                        fontWeight: isSel ? FontWeight.bold : FontWeight.normal,
                      ),
                      onSelected: (val) {
                        setState(() => _filterStatus = val ? st : null);
                      },
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: Text(
                  '${widget.lang.t('staffQueueTitle')} (${filteredApps.length})',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          if (filteredApps.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: Text(
                  widget.lang.t('noApplicationsFound'),
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ),
            )
          else
            ...filteredApps.map((app) => _buildStaffAppCard(app)),
        ],
      ),
    );
  }

  Widget _buildStaffAppCard(AssistanceApplication app) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => StaffApplicationDetail(
                app: app,
                appState: widget.appState,
                lang: widget.lang,
                theme: widget.theme,
              ),
            ),
          );
        },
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
                  Text(
                    app.referenceNumber,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0D5C75),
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
                app.applicantName,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Brgy. ${app.barangay} • ${app.assistanceType.title(widget.lang.langCode)}',
                style: TextStyle(fontSize: 13, color: Colors.grey[700]),
              ),
              const Divider(height: 20),
              Row(
                children: [
                  Icon(
                    app.isCompletenessConfirmed
                        ? Icons.check_circle
                        : Icons.pending_outlined,
                    size: 18,
                    color: app.isCompletenessConfirmed
                        ? Colors.green
                        : Colors.orange,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Docs: ${app.verifiedDocumentCount}/${app.totalRequiredDocumentCount} Verified',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: app.isCompletenessConfirmed
                            ? Colors.green[700]
                            : Colors.orange[800],
                      ),
                    ),
                  ),
                  Text(
                    '₱${app.requestedAmount.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0D5C75),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
