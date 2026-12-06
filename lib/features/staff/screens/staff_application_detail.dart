import 'package:flutter/material.dart';
import '../../../core/models/application.dart';
import '../../../core/providers/app_state.dart';
import '../../../core/providers/language_provider.dart';
import '../../../core/providers/theme_provider.dart';
import '../../../core/widgets/status_badge.dart';
import '../widgets/advance_stage_dialog.dart';
import '../widgets/document_checklist_tile.dart';
import '../widgets/document_preview_dialog.dart';

class StaffApplicationDetail extends StatefulWidget {
  final AssistanceApplication app;
  final AppState appState;
  final LanguageProvider lang;
  final ThemeProvider theme;

  const StaffApplicationDetail({
    super.key,
    required this.app,
    required this.appState,
    required this.lang,
    required this.theme,
  });

  @override
  State<StaffApplicationDetail> createState() => _StaffApplicationDetailState();
}

class _StaffApplicationDetailState extends State<StaffApplicationDetail> {
  late AssistanceApplication _currentApp;

  @override
  void initState() {
    super.initState();
    _currentApp = widget.app;
  }

  void _refreshApp() {
    setState(() {
      _currentApp =
          widget.appState.findByReference(_currentApp.referenceNumber) ??
              _currentApp;
    });
  }

  void _handleAdvanceStage() {
    final nextStage = _currentApp.status.nextStage;
    if (nextStage == null) return;

    if (_currentApp.status == ApplicationStatus.underReview &&
        !_currentApp.isCompletenessConfirmed) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(widget.lang.t('verifyDocsFirstWarning')),
          backgroundColor: const Color(0xFFB45309),
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (_) => AdvanceStageDialog(
        application: _currentApp,
        nextStage: nextStage,
        lang: widget.lang,
        onConfirm: (note) async {
          await widget.appState.updateApplicationStatus(
            refNumber: _currentApp.referenceNumber,
            newStatus: nextStage,
            staffName: widget.appState.currentUserName,
            office: 'Office of Barangay Affairs',
            note: note,
          );
          if (!mounted) return;
          _refreshApp();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '${widget.lang.t('stepLabel')} ${nextStage.stepIndex}: ${nextStage.label(widget.lang.langCode)}',
              ),
              backgroundColor: const Color(0xFF0D5C75),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final nextStage = _currentApp.status.nextStage;
    final currentStep = _currentApp.status.stepIndex;
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(title: Text(_currentApp.referenceNumber)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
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
                          '${widget.lang.t('stepLabel')} $currentStep ${widget.lang.t('ofSteps')} 5',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: primaryColor,
                          ),
                        ),
                        StatusBadge(
                          status: _currentApp.status,
                          langCode: widget.lang.langCode,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: currentStep / 5.0,
                        minHeight: 8,
                        backgroundColor: Colors.grey.withValues(alpha: 0.2),
                      ),
                    ),
                    const Divider(height: 22),
                    _buildRow('Applicant', _currentApp.applicantName),
                    const SizedBox(height: 8),
                    _buildRow('Mobile', _currentApp.mobileNumber),
                    const SizedBox(height: 8),
                    _buildRow('Barangay', _currentApp.barangay),
                    const SizedBox(height: 8),
                    _buildRow(
                      'Category',
                      _currentApp.assistanceType.title(widget.lang.langCode),
                    ),
                    const SizedBox(height: 8),
                    _buildRow(
                      'Fixed Grant',
                      '₱${_currentApp.requestedAmount.toStringAsFixed(0)}',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            Text(
              widget.lang.t('confirmDocuments'),
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              'Tap a document to inspect or toggle verification.',
              style: TextStyle(fontSize: 13, color: Colors.grey[600]),
            ),
            const SizedBox(height: 12),
            _buildCompletenessBanner(),
            const SizedBox(height: 14),
            ..._currentApp.documents.map(
              (doc) => DocumentChecklistTile(
                document: doc,
                onInspect: () {
                  showDialog(
                    context: context,
                    builder: (_) => DocumentPreviewDialog(
                      document: doc,
                      app: _currentApp,
                      onSave: (isVerified, remarks) async {
                        await widget.appState.toggleDocumentVerification(
                          _currentApp.referenceNumber,
                          doc.id,
                          isVerified,
                          remarks: remarks,
                        );
                        if (mounted) _refreshApp();
                      },
                    ),
                  );
                },
                onToggleVerified: (val) async {
                  await widget.appState.toggleDocumentVerification(
                    _currentApp.referenceNumber,
                    doc.id,
                    val,
                  );
                  if (mounted) _refreshApp();
                },
              ),
            ),
            const SizedBox(height: 20),
            if (nextStage != null)
              ElevatedButton.icon(
                icon: const Icon(Icons.arrow_forward_rounded),
                label: Text(
                  '${widget.lang.t('advanceNextStage')}: ${nextStage.label(widget.lang.langCode)}',
                  textAlign: TextAlign.center,
                ),
                onPressed: _handleAdvanceStage,
              )
            else
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFDCFCE7),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFF15803D)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.task_alt, color: Color(0xFF15803D)),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        widget.lang.t('completedAllStages'),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF15803D),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 24),
            const Text(
              'Checkpoint Audit Log',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ..._currentApp.checkpointLogs.reversed.map((log) {
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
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
                                fontSize: 14,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${log.timestamp.month}/${log.timestamp.day} ${log.timestamp.hour}:${log.timestamp.minute.toString().padLeft(2, '0')}',
                            style: TextStyle(
                                fontSize: 12, color: Colors.grey[500]),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${log.recordedBy} (${log.office})',
                        style: TextStyle(
                          fontSize: 12,
                          color: primaryColor,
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
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildCompletenessBanner() {
    final complete = _currentApp.isCompletenessConfirmed;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: complete ? const Color(0xFFDCFCE7) : const Color(0xFFFEF3C7),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: complete ? const Color(0xFF22C55E) : const Color(0xFFF59E0B),
        ),
      ),
      child: Row(
        children: [
          Icon(
            complete ? Icons.check_circle : Icons.warning_amber_rounded,
            color: complete ? const Color(0xFF15803D) : const Color(0xFFB45309),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              complete
                  ? 'All required documents verified complete.'
                  : '${_currentApp.verifiedDocumentCount} of ${_currentApp.totalRequiredDocumentCount} documents verified.',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: complete
                    ? const Color(0xFF15803D)
                    : const Color(0xFFB45309),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 100,
          child: Text(
            label,
            style: TextStyle(fontSize: 13, color: Colors.grey[600]),
          ),
        ),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
