import 'package:flutter/material.dart';
import '../../models/application.dart';
import '../../providers/app_state.dart';
import '../../providers/language_provider.dart';
import '../../providers/theme_provider.dart';
import '../../widgets/status_badge.dart';
import '../../widgets/document_preview_dialog.dart';
import 'ocr_scanner_skeleton.dart';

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

  void _showUpdateStatusDialog() {
    ApplicationStatus selectedStatus = _currentApp.status;
    final noteController = TextEditingController(
      text: 'Verified by Office of Barangay Affairs staff.',
    );

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              title: const Text('Update Status Checkpoint'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Select new official stage for ${_currentApp.referenceNumber}:',
                      style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 14),
                    ...ApplicationStatus.values.map((status) {
                      return RadioListTile<ApplicationStatus>(
                        dense: true,
                        title: Text(
                          status.label('en'),
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          status.label(widget.lang.langCode),
                          style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                        ),
                        value: status,
                        groupValue: selectedStatus,
                        onChanged: (val) {
                          if (val != null) {
                            setDialogState(() => selectedStatus = val);
                          }
                        },
                      );
                    }),
                    const SizedBox(height: 14),
                    const Text(
                      'Checkpoint Staff Note:',
                      style:
                          TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: noteController,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        hintText: 'Enter reason or remarks...',
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: const [
                        Icon(Icons.sms_outlined, size: 16, color: Colors.green),
                        SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            'Will automatically trigger SMS notification to applicant.',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.green,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(120, 44),
                  ),
                  onPressed: () {
                    widget.appState.updateApplicationStatus(
                      refNumber: _currentApp.referenceNumber,
                      newStatus: selectedStatus,
                      staffName: widget.appState.currentUserName,
                      office: 'Office of Barangay Affairs',
                      note: noteController.text.trim(),
                    );
                    Navigator.pop(ctx);
                    setState(() {
                      _currentApp = widget.appState
                          .findByReference(_currentApp.referenceNumber)!;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Status updated to "${selectedStatus.label('en')}". SMS triggered!',
                        ),
                        backgroundColor: const Color(0xFF0D5C75),
                      ),
                    );
                  },
                  child: const Text('Save Checkpoint'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Review: ${_currentApp.referenceNumber}'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status and Summary Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _currentApp.referenceNumber,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0D5C75),
                          ),
                        ),
                        StatusBadge(
                          status: _currentApp.status,
                          langCode: widget.lang.langCode,
                        ),
                      ],
                    ),
                    const Divider(height: 20),
                    _buildRow('Applicant Name', _currentApp.applicantName),
                    const SizedBox(height: 6),
                    _buildRow('Mobile Number', _currentApp.mobileNumber),
                    const SizedBox(height: 6),
                    _buildRow('Barangay', 'Brgy. ${_currentApp.barangay}, Quezon'),
                    const SizedBox(height: 6),
                    _buildRow(
                      'Assistance Type',
                      _currentApp.assistanceType.title('en'),
                    ),
                    const SizedBox(height: 6),
                    _buildRow(
                      'Requested Amount',
                      '₱${_currentApp.requestedAmount.toStringAsFixed(0)}',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Document Completeness Checking Section (The Primary Feature in Thesis Paper)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Document-Completeness Checklist',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                TextButton.icon(
                  icon: const Icon(Icons.document_scanner, size: 16),
                  label: const Text('OCR Skeleton'),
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
              ],
            ),
            Text(
              'Staff Confirmation: Verify submitted documents against office requirements before approval.',
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
            const SizedBox(height: 12),

            // Completeness Banner
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _currentApp.isCompletenessConfirmed
                    ? const Color(0xFFDCFCE7)
                    : const Color(0xFFFEF3C7),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _currentApp.isCompletenessConfirmed
                      ? const Color(0xFF22C55E)
                      : const Color(0xFFF59E0B),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    _currentApp.isCompletenessConfirmed
                        ? Icons.check_circle
                        : Icons.warning_amber_rounded,
                    color: _currentApp.isCompletenessConfirmed
                        ? const Color(0xFF15803D)
                        : const Color(0xFFB45309),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      _currentApp.isCompletenessConfirmed
                          ? 'All required documents verified complete by staff! Ready for next checkpoint.'
                          : '${_currentApp.verifiedDocumentCount} of ${_currentApp.totalRequiredDocumentCount} documents confirmed. Verification required.',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: _currentApp.isCompletenessConfirmed
                            ? const Color(0xFF15803D)
                            : const Color(0xFFB45309),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Document slots with switches
            ..._currentApp.documents.map((doc) {
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardTheme.color,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: doc.isVerifiedByStaff
                        ? Colors.green.withOpacity(0.4)
                        : Colors.grey.withOpacity(0.2),
                    width: doc.isVerifiedByStaff ? 1.5 : 1,
                  ),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (ctx) => DocumentPreviewDialog(
                        document: doc,
                        app: _currentApp,
                        onSave: (isVerified, remarks) {
                          widget.appState.toggleDocumentVerification(
                            _currentApp.referenceNumber,
                            doc.id,
                            isVerified,
                          );
                          doc.remarks = remarks;
                          setState(() {
                            _currentApp = widget.appState
                                .findByReference(_currentApp.referenceNumber)!;
                          });
                        },
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Icon(
                          doc.isVerifiedByStaff
                              ? Icons.check_box
                              : Icons.check_box_outline_blank,
                          color: doc.isVerifiedByStaff
                              ? Colors.green
                              : Colors.grey[400],
                          size: 24,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                doc.name,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                doc.isVerifiedByStaff
                                    ? (doc.remarks?.isNotEmpty == true
                                        ? 'Verified: ${doc.remarks}'
                                        : 'Verified by staff (Present & legible)')
                                    : (doc.remarks?.isNotEmpty == true
                                        ? 'Issue: ${doc.remarks}'
                                        : 'Tap to inspect / verify document'),
                                style: TextStyle(
                                  fontSize: 11,
                                  color: doc.isVerifiedByStaff
                                      ? Colors.green[700]
                                      : Colors.orange[700],
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: 'Inspect Document',
                          icon: const Icon(Icons.visibility_outlined,
                              size: 20, color: Color(0xFF0D5C75)),
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (ctx) => DocumentPreviewDialog(
                                document: doc,
                                app: _currentApp,
                                onSave: (isVerified, remarks) {
                                  widget.appState.toggleDocumentVerification(
                                    _currentApp.referenceNumber,
                                    doc.id,
                                    isVerified,
                                  );
                                  doc.remarks = remarks;
                                  setState(() {
                                    _currentApp = widget.appState.findByReference(
                                        _currentApp.referenceNumber)!;
                                  });
                                },
                              ),
                            );
                          },
                        ),
                        Switch(
                          value: doc.isVerifiedByStaff,
                          activeColor: const Color(0xFF0D5C75),
                          onChanged: (val) {
                            widget.appState.toggleDocumentVerification(
                              _currentApp.referenceNumber,
                              doc.id,
                              val,
                            );
                            setState(() {
                              _currentApp = widget.appState
                                  .findByReference(_currentApp.referenceNumber)!;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 20),

            // Action Buttons
            ElevatedButton.icon(
              icon: const Icon(Icons.edit_calendar),
              label: const Text('Update Status Checkpoint & Notify Resident'),
              onPressed: _showUpdateStatusDialog,
            ),
            const SizedBox(height: 24),

            // Checkpoint Audit Trail
            const Text(
              'Checkpoint Audit Log (History)',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ..._currentApp.checkpointLogs.reversed.map((log) {
              return Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardTheme.color,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.withOpacity(0.2)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.check_circle_outline,
                        size: 18, color: Color(0xFF0D5C75)),
                    const SizedBox(width: 10),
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
                                  fontSize: 13,
                                ),
                              ),
                              Text(
                                '${log.timestamp.month}/${log.timestamp.day} ${log.timestamp.hour}:${log.timestamp.minute.toString().padLeft(2, '0')}',
                                style: TextStyle(
                                    fontSize: 11, color: Colors.grey[500]),
                              ),
                            ],
                          ),
                          Text(
                            'Recorded by: ${log.recordedBy} (${log.office})',
                            style: TextStyle(
                              fontSize: 11,
                              color: const Color(0xFF0D5C75),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            log.note,
                            style: TextStyle(
                                fontSize: 11, color: Colors.grey[700]),
                          ),
                        ],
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

  Widget _buildRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 13, color: Colors.grey[600]),
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
