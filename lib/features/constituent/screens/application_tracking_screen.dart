import 'package:flutter/material.dart';
import '../../../core/models/application.dart';
import '../../../core/providers/app_state.dart';
import '../../../core/providers/language_provider.dart';
import '../../../core/providers/theme_provider.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../core/widgets/timeline_widget.dart';
import '../widgets/claim_stub_dialog.dart';

class ApplicationTrackingScreen extends StatefulWidget {
  final AppState appState;
  final LanguageProvider lang;
  final ThemeProvider theme;
  final String? initialReference;

  const ApplicationTrackingScreen({
    super.key,
    required this.appState,
    required this.lang,
    required this.theme,
    this.initialReference,
  });

  @override
  State<ApplicationTrackingScreen> createState() =>
      _ApplicationTrackingScreenState();
}

class _ApplicationTrackingScreenState extends State<ApplicationTrackingScreen> {
  late TextEditingController _searchController;
  AssistanceApplication? _selectedApp;
  bool _searched = false;

  @override
  void initState() {
    super.initState();
    final visible = widget.appState.visibleApplications;
    final defaultRef = widget.initialReference ??
        (visible.isNotEmpty ? visible.first.referenceNumber : '');
    _searchController = TextEditingController(text: defaultRef);
    if (defaultRef.isNotEmpty) {
      _selectedApp = widget.appState.findByReference(defaultRef);
      _searched = true;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _search() {
    final ref = _searchController.text.trim();
    setState(() {
      _searched = true;
      _selectedApp = widget.appState.findByReference(ref);
    });
  }

  @override
  Widget build(BuildContext context) {
    final visibleApps = widget.appState.visibleApplications;
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lang.t('trackStatus')),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.lang.t('enterRefPrompt'),
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    textCapitalization: TextCapitalization.characters,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.search),
                      hintText: 'TQ-2026-0812',
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear, size: 18),
                              onPressed: () {
                                _searchController.clear();
                                setState(() {
                                  _selectedApp = null;
                                  _searched = false;
                                });
                              },
                            )
                          : null,
                    ),
                    onSubmitted: (_) => _search(),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(88, 54),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  onPressed: _search,
                  child: Text(widget.lang.t('trackButton')),
                ),
              ],
            ),
            const SizedBox(height: 14),

            if (visibleApps.isNotEmpty) ...[
              Text(
                widget.lang.t('recentApplications'),
                style: TextStyle(fontSize: 13, color: Colors.grey[600]),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: visibleApps.map((app) {
                  final isCurrent =
                      _selectedApp?.referenceNumber == app.referenceNumber;
                  return ActionChip(
                    label: Text(
                      app.referenceNumber,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight:
                            isCurrent ? FontWeight.bold : FontWeight.normal,
                        color: isCurrent ? Colors.white : null,
                      ),
                    ),
                    backgroundColor: isCurrent
                        ? primaryColor
                        : Colors.grey.withValues(alpha: 0.12),
                    onPressed: () {
                      _searchController.text = app.referenceNumber;
                      setState(() {
                        _selectedApp = app;
                        _searched = true;
                      });
                    },
                  );
                }).toList(),
              ),
            ],
            const SizedBox(height: 24),

            if (_selectedApp != null)
              _buildTrackingDetails(_selectedApp!)
            else if (_searched)
              _buildNotFound()
            else
              _buildPlaceholder(),
          ],
        ),
      ),
    );
  }

  Widget _buildTrackingDetails(AssistanceApplication app) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      app.referenceNumber,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                      ),
                    ),
                    StatusBadge(
                      status: app.status,
                      langCode: widget.lang.langCode,
                      isLarge: true,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  app.assistanceType.title(widget.lang.langCode),
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[700],
                  ),
                ),
                const Divider(height: 24),
                _buildDetailRow(
                  icon: Icons.person_outline,
                  label: 'Applicant',
                  value: app.applicantName,
                ),
                const SizedBox(height: 10),
                _buildDetailRow(
                  icon: Icons.location_on_outlined,
                  label: 'Barangay',
                  value: app.barangay,
                ),
                const SizedBox(height: 10),
                _buildDetailRow(
                  icon: Icons.calendar_today_outlined,
                  label: 'Submitted',
                  value:
                      '${app.dateSubmitted.month}/${app.dateSubmitted.day}/${app.dateSubmitted.year}',
                ),
                const SizedBox(height: 10),
                _buildDetailRow(
                  icon: Icons.payments_outlined,
                  label: 'Amount',
                  value: '₱${app.requestedAmount.toStringAsFixed(0)}',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),

        OutlinedButton.icon(
          icon: const Icon(Icons.receipt_long_outlined),
          label: const Text('View Official Claim Stub'),
          onPressed: () {
            showDialog(
              context: context,
              builder: (_) => ClaimStubDialog(
                app: app,
                langCode: widget.lang.langCode,
              ),
            );
          },
        ),
        const SizedBox(height: 24),

        Text(
          widget.lang.t('applicationOverview'),
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: TimelineWidget(
              currentStatus: app.status,
              langCode: widget.lang.langCode,
            ),
          ),
        ),
        const SizedBox(height: 24),

        const Text(
          'Checkpoint History',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...app.checkpointLogs.reversed.map((log) {
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          log.statusName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${log.timestamp.month}/${log.timestamp.day} ${log.timestamp.hour}:${log.timestamp.minute.toString().padLeft(2, '0')}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${log.recordedBy} (${log.office})',
                    style: TextStyle(
                      fontSize: 13,
                      color: primaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    log.note,
                    style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey[600]),
        const SizedBox(width: 10),
        Text(
          '$label: ',
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  Widget _buildNotFound() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Column(
          children: [
            Icon(Icons.search_off_rounded, size: 56, color: Colors.grey[400]),
            const SizedBox(height: 12),
            Text(
              widget.lang.t('noApplicationsFound'),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 48),
        child: Text(
          widget.lang.t('enterRefPrompt'),
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
      ),
    );
  }
}
