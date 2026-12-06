import 'package:flutter/material.dart';
import '../../../core/models/application.dart';
import '../../../core/widgets/status_badge.dart';

class ClaimStubDialog extends StatelessWidget {
  final AssistanceApplication app;
  final String langCode;

  const ClaimStubDialog({
    super.key,
    required this.app,
    required this.langCode,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 440),
        padding: const EdgeInsets.all(22),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Close button & title
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 32),
                  const Text(
                    'Official Claim Stub',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.2,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, size: 20),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Municipal Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF0D5C75).withOpacity(0.08),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                      color: const Color(0xFF0D5C75).withOpacity(0.2)),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.account_balance,
                        size: 32, color: Color(0xFF0D5C75)),
                    const SizedBox(height: 6),
                    const Text(
                      'MUNICIPALITY OF QUEZON, BUKIDNON',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                        color: Color(0xFF0D5C75),
                      ),
                    ),
                    Text(
                      'OFFICE OF BARANGAY AFFAIRS',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'ACKNOWLEDGEMENT REFERENCE',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      app.referenceNumber,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                        color: Color(0xFF0D5C75),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Visual QR / Barcode Graphic representation
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.withOpacity(0.3)),
                ),
                child: Column(
                  children: [
                    // Barcode lines simulation
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(32, (i) {
                        final isThick = (i % 3 == 0) || (i % 7 == 0);
                        return Container(
                          width: isThick ? 3.5 : 1.8,
                          height: 38,
                          margin: const EdgeInsets.symmetric(horizontal: 1.5),
                          color: Colors.black87,
                        );
                      }),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '* ${app.referenceNumber} *',
                      style: const TextStyle(
                        fontSize: 10,
                        fontFamily: 'monospace',
                        letterSpacing: 2,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // Application Info Table
              _buildStubRow('Beneficiary', app.applicantName),
              _buildStubRow('Barangay', 'Brgy. ${app.barangay}, Quezon'),
              _buildStubRow('Assistance Category', app.assistanceType.title(langCode)),
              _buildStubRow('Grant Amount', '₱${app.requestedAmount.toStringAsFixed(0)}'),
              _buildStubRow(
                'Submission Date',
                '${app.dateSubmitted.month}/${app.dateSubmitted.day}/${app.dateSubmitted.year}',
              ),
              const SizedBox(height: 8),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Current Status:',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  StatusBadge(status: app.status, langCode: langCode),
                ],
              ),
              const Divider(height: 24),

              // Official intake stamp box
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF3C7),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFF59E0B)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.verified_user,
                        color: Color(0xFFB45309), size: 24),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'VALIDATION STAMP: INTAKE CONFIRMED',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFB45309),
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Please present this digital slip and 1 valid government ID when claiming your cash grant at the municipal cashier.',
                            style: TextStyle(fontSize: 10, color: Color(0xFF78350F)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Print / Save Button
              ElevatedButton.icon(
                icon: const Icon(Icons.share, size: 18),
                label: const Text('Save / Share Acknowledgement Stub'),
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Claim Stub for ${app.referenceNumber} saved to device!',
                      ),
                      backgroundColor: const Color(0xFF0D5C75),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStubRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
