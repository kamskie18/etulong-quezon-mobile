import 'package:flutter/material.dart';
import '../../models/application.dart';
import '../../providers/app_state.dart';
import '../../providers/language_provider.dart';
import '../../providers/theme_provider.dart';
import 'application_tracking_screen.dart';

class NewApplicationScreen extends StatefulWidget {
  final AppState appState;
  final LanguageProvider lang;
  final ThemeProvider theme;
  final AssistanceType? preselectedType;

  const NewApplicationScreen({
    super.key,
    required this.appState,
    required this.lang,
    required this.theme,
    this.preselectedType,
  });

  @override
  State<NewApplicationScreen> createState() => _NewApplicationScreenState();
}

class _NewApplicationScreenState extends State<NewApplicationScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _mobileController;
  late TextEditingController _amountController;
  late AssistanceType _selectedType;
  String _selectedBarangay = 'Poblacion';

  // Real 31 Barangays of Quezon, Bukidnon (PSA Census 2024 listed in Chapter 1)
  final List<String> _barangays = [
    'Poblacion',
    'Libertad',
    'Butong',
    'Salawagan',
    'Minsalsagan',
    'Pinukpukan',
    'Kiburiao',
    'C-Handumanan',
    'Dumalama',
    'Mahayag',
    'Minongan',
    'Paitan',
    'Palacapao',
    'Puntian',
    'San Jose',
    'San Roque',
    'Sta. Cruz',
    'Sta. Felomina',
    'Linabo',
    'Lipa',
    'Lumintao',
    'Kawayan',
  ];

  @override
  void initState() {
    super.initState();
    _nameController =
        TextEditingController(text: widget.appState.currentUserName);
    _mobileController =
        TextEditingController(text: widget.appState.currentUserMobile);
    _amountController = TextEditingController(text: '3000');
    _selectedType = widget.preselectedType ?? AssistanceType.cashAssistance;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _mobileController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final amount = double.tryParse(_amountController.text) ?? 3000.0;

      final newApp = widget.appState.submitNewApplication(
        applicantName: _nameController.text.trim(),
        mobileNumber: _mobileController.text.trim(),
        barangay: _selectedBarangay,
        assistanceType: _selectedType,
        requestedAmount: amount,
      );

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Row(
            children: const [
              Icon(Icons.check_circle, color: Color(0xFF15803D), size: 28),
              SizedBox(width: 10),
              Text('Application Submitted'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Malampuson nga na-record ang imong aplikasyon sa Office of Barangay Affairs.',
                style: TextStyle(fontSize: 14, color: Colors.grey[700]),
              ),
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF0D5C75).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFF0D5C75).withOpacity(0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Your Reference Number:',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      newApp.referenceNumber,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0D5C75),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Nakadawat ka usab og simulated SMS confirmation sa imong numero.',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(ctx); // Close dialog
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ApplicationTrackingScreen(
                      appState: widget.appState,
                      lang: widget.lang,
                      theme: widget.theme,
                      initialReference: newApp.referenceNumber,
                    ),
                  ),
                );
              },
              child: const Text('Track Application Now'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lang.t('applyNow')),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Application Form (Pangayo og Ayuda)',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                'Municipality of Quezon, Bukidnon • Office of Barangay Affairs',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
              const SizedBox(height: 20),

              // Assistance Type Dropdown
              const Text(
                'Type of Assistance:',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              const SizedBox(height: 6),
              DropdownButtonFormField<AssistanceType>(
                value: _selectedType,
                decoration: const InputDecoration(),
                items: AssistanceType.values.map((type) {
                  return DropdownMenuItem(
                    value: type,
                    child: Text(type.title(widget.lang.langCode)),
                  );
                }).toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _selectedType = val);
                },
              ),
              const SizedBox(height: 16),

              // Full Name
              const Text(
                'Full Name of Applicant (Pangalan sa Aplikante):',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              const SizedBox(height: 6),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: (val) =>
                    (val == null || val.isEmpty) ? 'Please enter your name' : null,
              ),
              const SizedBox(height: 16),

              // Mobile Number
              const Text(
                'Mobile Number for SMS Notifications:',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              const SizedBox(height: 6),
              TextFormField(
                controller: _mobileController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.phone_android),
                ),
                validator: (val) => (val == null || val.isEmpty)
                    ? 'Please enter mobile number'
                    : null,
              ),
              const SizedBox(height: 16),

              // Barangay in Quezon Bukidnon
              const Text(
                'Barangay in Quezon, Bukidnon:',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              const SizedBox(height: 6),
              DropdownButtonFormField<String>(
                value: _selectedBarangay,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.location_city_outlined),
                ),
                items: _barangays.map((b) {
                  return DropdownMenuItem(
                    value: b,
                    child: Text('Barangay $b'),
                  );
                }).toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _selectedBarangay = val);
                },
              ),
              const SizedBox(height: 16),

              // Amount
              const Text(
                'Estimated Amount Needed (₱ PHP):',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              const SizedBox(height: 6),
              TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.money),
                  hintText: 'e.g. 3000',
                ),
                validator: (val) =>
                    (val == null || val.isEmpty) ? 'Please enter amount' : null,
              ),
              const SizedBox(height: 24),

              // Attached Document Placeholders (Constituent intake)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardTheme.color,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.grey.withOpacity(0.25)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.attachment, color: Color(0xFF0D5C75)),
                        SizedBox(width: 8),
                        Text(
                          'Document Checklist Attachments:',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'All required documents will be submitted in 3 copies to Office of Barangay Affairs staff upon intake.',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 12),
                    ..._selectedType
                        .requiredDocuments(widget.lang.langCode)
                        .map((docName) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            const Icon(Icons.check_circle_outline,
                                color: Color(0xFF15803D), size: 18),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                docName,
                                style: const TextStyle(fontSize: 13),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.grey[200],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                'Attached',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Submit button
              ElevatedButton.icon(
                icon: const Icon(Icons.send_rounded),
                label: Text(widget.lang.t('applyNow')),
                onPressed: _submit,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
