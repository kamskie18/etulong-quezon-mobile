import 'package:flutter/material.dart';
import '../../../core/models/application.dart';

class DocumentPreviewDialog extends StatefulWidget {
  final DocumentItem document;
  final AssistanceApplication app;
  final Function(bool isVerified, String? remarks) onSave;

  const DocumentPreviewDialog({
    super.key,
    required this.document,
    required this.app,
    required this.onSave,
  });

  @override
  State<DocumentPreviewDialog> createState() => _DocumentPreviewDialogState();
}

class _DocumentPreviewDialogState extends State<DocumentPreviewDialog> {
  late bool _isVerified;
  late TextEditingController _remarksController;
  String _conditionStatus = 'Legible & Complete';

  @override
  void initState() {
    super.initState();
    _isVerified = widget.document.isVerifiedByStaff;
    _remarksController =
        TextEditingController(text: widget.document.remarks ?? '');
  }

  @override
  void dispose() {
    _remarksController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 500, maxHeight: 680),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Dialog Title & Close
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Document Inspector',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0D5C75),
                        ),
                      ),
                      Text(
                        widget.document.name,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const Divider(height: 18),

            // Simulated Document Preview Sheet
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Simulated Paper Document Visual
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.amber[50]?.withOpacity(0.35) ??
                            const Color(0xFFFAF9F6),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.withOpacity(0.3)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Header
                          const Text(
                            'REPUBLIC OF THE PHILIPPINES',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.8,
                            ),
                          ),
                          const Text(
                            'PROVINCE OF BUKIDNON • MUNICIPALITY OF QUEZON',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            'BARANGAY ${widget.app.barangay.toUpperCase()}',
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0D5C75),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: const Color(0xFF0D5C75), width: 1.5),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              widget.document.name.toUpperCase(),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF0D5C75),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Document Body Preview Text
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'TO WHOM IT MAY CONCERN:\n\n'
                              'This certifies that ${widget.app.applicantName.toUpperCase()}, of legal age, Filipino, and a bona fide resident of Barangay ${widget.app.barangay}, Quezon, Bukidnon, is an eligible constituent of good moral standing with verified crisis assistance record under ${widget.app.referenceNumber}.\n\n'
                              'Issued upon request for official financial/cash assistance validation.',
                              style: TextStyle(
                                fontSize: 11,
                                height: 1.4,
                                color: Colors.grey[800],
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Official Seal & Signatory Placeholder
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: const Color(0xFF0D5C75)
                                          .withOpacity(0.5),
                                      width: 1),
                                ),
                                child: const Icon(Icons.verified,
                                    size: 24, color: Color(0xFF0D5C75)),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  const Text(
                                    'PUNONG BARANGAY / DESIGNEE',
                                    style: TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'Municipality of Quezon, Bukidnon',
                                    style: TextStyle(
                                        fontSize: 8, color: Colors.grey[600]),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Technical Condition Properties
                    const Text(
                      'Inspection Flags (Staff Review):',
                      style:
                          TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _buildConditionChip(
                          label: 'Legible & Complete',
                          icon: Icons.check_circle,
                          color: Colors.green,
                        ),
                        _buildConditionChip(
                          label: 'Blurry / Needs Resubmission',
                          icon: Icons.blur_on,
                          color: Colors.orange,
                        ),
                        _buildConditionChip(
                          label: 'Wrong Document Type',
                          icon: Icons.error_outline,
                          color: Colors.red,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Staff Remarks input
                    const Text(
                      'Staff Assessment Remarks / Notes:',
                      style:
                          TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _remarksController,
                      maxLines: 2,
                      decoration: InputDecoration(
                        hintText:
                            'e.g. Document authenticated, valid registry number.',
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: Icon(
                      _isVerified ? Icons.check : Icons.save,
                      size: 18,
                    ),
                    label: Text(_isVerified ? 'Confirm Verified' : 'Save Review'),
                    onPressed: () {
                      widget.onSave(_isVerified, _remarksController.text.trim());
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConditionChip({
    required String label,
    required IconData icon,
    required Color color,
  }) {
    final isSelected = _conditionStatus == label;
    return ChoiceChip(
      avatar: Icon(icon, size: 16, color: isSelected ? Colors.white : color),
      label: Text(label, style: const TextStyle(fontSize: 11)),
      selected: isSelected,
      selectedColor: color,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : null,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      onSelected: (val) {
        if (val) {
          setState(() {
            _conditionStatus = label;
            if (label == 'Legible & Complete') {
              _isVerified = true;
              if (_remarksController.text.isEmpty) {
                _remarksController.text = 'Document verified legible & complete.';
              }
            } else {
              _isVerified = false;
              _remarksController.text = label;
            }
          });
        }
      },
    );
  }
}
