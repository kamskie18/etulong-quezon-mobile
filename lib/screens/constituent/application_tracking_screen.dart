import 'package:flutter/material.dart';
import '../../models/application.dart';
import '../../providers/app_state.dart';
import '../../providers/language_provider.dart';
import '../../providers/theme_provider.dart';
import '../../widgets/status_badge.dart';
import '../../widgets/timeline_widget.dart';
import '../../widgets/claim_stub_dialog.dart';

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
    final defaultRef = widget.initialReference ??
        (widget.appState.applications.isNotEmpty
            ? widget.appState.applications.first.referenceNumber
            : '');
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
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lang.t('trackStatus')),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Input Box
            Text(
              widget.lang.t('enterRefPrompt'),
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    textCapitalization: TextCapitalization.characters,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.search),
                      hintText: 'e.g. TQ-2026-0812',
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
                    minimumSize: const Size(90, 54),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  onPressed: _search,
                  child: const Text('Track'),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Quick Select Pill Chips
            if (widget.appState.applications.isNotEmpty) ...[
              Text(
                'Recent References in Quezon, Bukidnon:',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
              const SizedBox(height: 6),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: widget.appState.applications.map((app) {
                    final isCurrent = _selectedApp?.referenceNumber ==
                        app.referenceNumber;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ActionChip(
                        label: Text(
                          app.referenceNumber,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: isCurrent
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: isCurrent ? Colors.white : null,
                          ),
                        ),
                        backgroundColor: isCurrent
                            ? const Color(0xFF0D5C75)
                            : Colors.grey.withOpacity(0.12),
                        onPressed: () {
                          _searchController.text = app.referenceNumber;
                          setState(() {
                            _selectedApp = app;
                            _searched = true;
                          });
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
            const SizedBox(height: 24),

            // Result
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Summary Card
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          app.referenceNumber,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0D5C75),
                          ),
                        ),
                        Text(
                          app.assistanceType.title(widget.lang.langCode),
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                    StatusBadge(
                      status: app.status,
                      langCode: widget.lang.langCode,
                      isLarge: true,
                    ),
                  ],
                ),
                const Divider(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: _buildDetailItem(
                        icon: Icons.person_outline,
                        label: 'Applicant',
                        value: app.applicantName,
                      ),
                    ),
                    Expanded(
                      child: _buildDetailItem(
                        icon: Icons.location_on_outlined,
                        label: 'Barangay',
                        value: app.barangay,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildDetailItem(
                        icon: Icons.calendar_today_outlined,
                        label: 'Submitted Date',
                        value:
                            '${app.dateSubmitted.month}/${app.dateSubmitted.day}/${app.dateSubmitted.year}',
                      ),
                    ),
                    Expanded(
                      child: _buildDetailItem(
                        icon: Icons.payments_outlined,
                        label: 'Grant Amount',
                        value: '₱${app.requestedAmount.toStringAsFixed(0)}',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),

        // Digital Claim Stub Button
        OutlinedButton.icon(
          icon: const Icon(Icons.receipt_long, color: Color(0xFF0D5C75)),
          label: const Text(
            'View Official Claim Stub / Acknowledgement Slip',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: Color(0xFF0D5C75), width: 1.5),
            backgroundColor: const Color(0xFF0D5C75).withOpacity(0.04),
          ),
          onPressed: () {
            showDialog(
              context: context,
              builder: (ctx) => ClaimStubDialog(
                app: app,
                langCode: widget.lang.langCode,
              ),
            );
          },
        ),
        const SizedBox(height: 24),

        // Timeline Section (Matches Presentation Slide 1 & 4)
        Text(
          'Application Status Timeline (Pagsubaybay):',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          'Official checkpoints recorded by Office of Barangay Affairs staff.',
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Theme.of(context).cardTheme.color,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.withOpacity(0.2)),
          ),
          child: TimelineWidget(
            currentStatus: app.status,
            langCode: widget.lang.langCode,
          ),
        ),
        const SizedBox(height: 24),

        // Checkpoint Audit Log Trail
        Text(
          'Official Checkpoint History (Talaan):',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...app.checkpointLogs.reversed.map((log) {
          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Theme.of(context).cardTheme.color,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.withOpacity(0.2)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.history_toggle_off,
                    size: 20, color: Color(0xFF0D5C75)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            log.statusName,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            '${log.timestamp.month}/${log.timestamp.day} ${log.timestamp.hour}:${log.timestamp.minute.toString().padLeft(2, '0')}',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[500],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'By: ${log.recordedBy} (${log.office})',
                        style: TextStyle(
                          fontSize: 12,
                          color: const Color(0xFF0D5C75),
                          fontWeight: FontWeight.w500,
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
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildDetailItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey[600]),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(fontSize: 11, color: Colors.grey[500]),
              ),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ],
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
            Icon(Icons.search_off, size: 60, color: Colors.grey[400]),
            const SizedBox(height: 12),
            const Text(
              'Walay Nakit-an nga Aplikasyon',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              'Palihug susiha kon sakto ang Reference Number (Pananglitan: TQ-2026-0812).',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 50),
        child: Column(
          children: [
            Icon(Icons.track_changes, size: 60, color: Colors.grey[300]),
            const SizedBox(height: 12),
            Text(
              'Isulod ang imong Reference Number sa taas.',
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }
}
