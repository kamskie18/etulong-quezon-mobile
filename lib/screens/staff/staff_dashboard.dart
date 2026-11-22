import 'package:flutter/material.dart';
import '../../models/application.dart';
import '../../providers/app_state.dart';
import '../../providers/language_provider.dart';
import '../../providers/theme_provider.dart';
import '../../widgets/app_header.dart';
import '../../widgets/status_badge.dart';
import 'staff_application_detail.dart';
import 'ocr_scanner_skeleton.dart';
import '../settings/settings_screen.dart';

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
    final allApps = widget.appState.applications;
    final filteredApps = allApps.where((app) {
      final matchesStatus =
          _filterStatus == null || app.status == _filterStatus;
      final q = _searchQuery.toLowerCase();
      final matchesQuery = q.isEmpty ||
          app.referenceNumber.toLowerCase().contains(q) ||
          app.applicantName.toLowerCase().contains(q) ||
          app.barangay.toLowerCase().contains(q);
      return matchesStatus && matchesQuery;
    }).toList();

    return Scaffold(
      appBar: AppHeader(
        title: 'Office of Barangay Affairs',
        subtitle: 'Staff Intake & Document Checking Portal',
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
            // Staff Welcome Banner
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
                      color: Colors.white.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.badge, color: Colors.white, size: 28),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Authorized Staff Session',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          widget.appState.currentUserName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Municipality of Quezon, Bukidnon',
                          style: TextStyle(
                            color: Colors.white60,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Button to open OCR Scanner Skeleton (Feature preview requested by user)
            OutlinedButton.icon(
              icon: const Icon(Icons.document_scanner_outlined,
                  color: Color(0xFF0D5C75)),
              label: const Text(
                'Open OCR Scanner Skeleton (Phase 2 Preview)',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFF0D5C75), width: 1.5),
                backgroundColor: const Color(0xFF0D5C75).withOpacity(0.04),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OcrScannerSkeleton(
                      lang: widget.lang,
                      theme: widget.theme,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 18),

            // Search Bar
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: 'Search by reference number, name, or barangay...',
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
            const SizedBox(height: 16),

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
                    final count =
                        allApps.where((a) => a.status == st).length;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text('${st.label('en')} ($count)'),
                        selected: isSel,
                        selectedColor: const Color(0xFF0D5C75),
                        labelStyle: TextStyle(
                          color: isSel ? Colors.white : null,
                          fontWeight:
                              isSel ? FontWeight.bold : FontWeight.normal,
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

            // Applications Queue Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Application Queue (${filteredApps.length})',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Manual Verification Active',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.green[700],
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            if (filteredApps.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: Column(
                    children: [
                      Icon(Icons.inbox, size: 50, color: Colors.grey[400]),
                      const SizedBox(height: 10),
                      Text(
                        'No applications found in this filter.',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              )
            else
              ...filteredApps.map((app) => _buildStaffAppCard(app)),
          ],
        ),
      ),
    );
  }

  Widget _buildStaffAppCard(AssistanceApplication app) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  Icon(Icons.location_on, size: 14, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    'Brgy. ${app.barangay}, Quezon, Bukidnon',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(Icons.category_outlined, size: 14, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    app.assistanceType.title('en'),
                    style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                  ),
                  const Spacer(),
                  Text(
                    '₱${app.requestedAmount.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0D5C75),
                    ),
                  ),
                ],
              ),
              const Divider(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        app.isCompletenessConfirmed
                            ? Icons.check_circle
                            : Icons.pending,
                        size: 16,
                        color: app.isCompletenessConfirmed
                            ? Colors.green
                            : Colors.orange,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Docs: ${app.verifiedDocumentCount}/${app.totalRequiredDocumentCount} Verified',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: app.isCompletenessConfirmed
                              ? Colors.green[800]
                              : Colors.orange[800],
                        ),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(110, 36),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                    ),
                    onPressed: () {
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
                    child: const Text('Review & Check',
                        style: TextStyle(fontSize: 12)),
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
