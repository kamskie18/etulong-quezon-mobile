import 'package:flutter/material.dart';
import '../../models/application.dart';
import '../../providers/language_provider.dart';
import '../../providers/theme_provider.dart';

class RequirementsGuidanceScreen extends StatefulWidget {
  final LanguageProvider lang;
  final ThemeProvider theme;
  final AssistanceType? selectedType;

  const RequirementsGuidanceScreen({
    super.key,
    required this.lang,
    required this.theme,
    this.selectedType,
  });

  @override
  State<RequirementsGuidanceScreen> createState() =>
      _RequirementsGuidanceScreenState();
}

class _RequirementsGuidanceScreenState extends State<RequirementsGuidanceScreen> {
  late AssistanceType _currentType;

  @override
  void initState() {
    super.initState();
    _currentType = widget.selectedType ?? AssistanceType.cashAssistance;
  }

  @override
  Widget build(BuildContext context) {
    final docs = _currentType.requiredDocuments(widget.lang.langCode);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lang.t('requirementsTitle')),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category Selector Chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: AssistanceType.values.map((type) {
                  final isSelected = type == _currentType;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(
                        type.title(widget.lang.langCode).split('(').first.trim(),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.normal,
                          color: isSelected ? Colors.white : null,
                        ),
                      ),
                      selected: isSelected,
                      selectedColor: const Color(0xFF0D5C75),
                      onSelected: (val) {
                        if (val) setState(() => _currentType = type);
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 20),

            // Header info box
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF0D5C75).withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF0D5C75).withOpacity(0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _currentType.title(widget.lang.langCode),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0D5C75),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _currentType.subtitle(widget.lang.langCode),
                    style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Guidance & instructions from thesis paper Table 1
            Text(
              'Giya sa Pag-andam (Guidance):',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF3C7),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFF59E0B).withOpacity(0.3)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.lightbulb_outline,
                      color: Color(0xFFB45309), size: 22),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Pahinumdom gikan sa Munisipyo: Sumala sa lagda sa Office of Barangay Affairs, ang tanang dokumento kinahanglan andamon sa 3 ka kopya (three copies) una moadto sa intake counter.',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.amber[900],
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Checklist of Documents (Slide 3)
            Text(
              'Required Documents (Mga Gikinahanglang Papeles):',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...docs.asMap().entries.map((entry) {
              final index = entry.key + 1;
              final docName = entry.value;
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
                    Container(
                      width: 28,
                      height: 28,
                      decoration: const BoxDecoration(
                        color: Color(0xFF0D5C75),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '$index',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            docName,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _getDocumentDescription(docName),
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),

            const SizedBox(height: 24),
            // Important Notice under Data Privacy Act
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.security, size: 20, color: Color(0xFF475569)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Protected under the Data Privacy Act of 2012 (RA 10173). Personal documents will only be accessed by authorized municipal staff.',
                      style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getDocumentDescription(String doc) {
    if (doc.contains('Indigency')) {
      return 'Obtained from your local Barangay Hall certifying financial status.';
    } else if (doc.contains('Reseta') || doc.contains('Prescription')) {
      return 'Official prescription signed and licensed by attending physician.';
    } else if (doc.contains('Hospital') || doc.contains('Medical')) {
      return 'Official statement of account or certificate from clinic/hospital.';
    } else if (doc.contains('Death')) {
      return 'Civil registrar registered copy with official registry number.';
    } else if (doc.contains('Funeral')) {
      return 'Signed contract agreement with funeral parlor detailing fees.';
    } else if (doc.contains('Registration') || doc.contains('Enrollment')) {
      return 'Current semester enrollment certificate or school assessment form.';
    } else if (doc.contains('Cedula')) {
      return 'Community Tax Certificate issued by Barangay or Municipal Treasurer.';
    } else {
      return 'Valid government-issued ID (UMID, Driver\'s License, Voter\'s, PhilSys, Senior, or Student ID).';
    }
  }
}
