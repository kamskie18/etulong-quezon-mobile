import 'package:flutter/material.dart';
import '../../../core/models/application.dart';
import '../../../core/providers/language_provider.dart';
import '../../../core/providers/theme_provider.dart';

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

class _RequirementsGuidanceScreenState
    extends State<RequirementsGuidanceScreen> {
  late AssistanceType _currentType;

  @override
  void initState() {
    super.initState();
    _currentType = widget.selectedType ?? AssistanceType.cashAssistance;
  }

  @override
  Widget build(BuildContext context) {
    final docs = _currentType.requiredDocuments(widget.lang.langCode);
    final primaryColor = Theme.of(context).colorScheme.primary;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // High-contrast highlight colors readable in BOTH Light and Dark mode
    final highlightBg = isDark
        ? const Color(0xFF1E293B)
        : const Color(0xFFFFFBEB);
    final highlightAccent = isDark
        ? const Color(0xFFFBBF24)
        : const Color(0xFFB45309);
    final highlightTextColor = isDark
        ? const Color(0xFFF8FAFC)
        : const Color(0xFF1E293B);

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
                        type.title(widget.lang.langCode),
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.normal,
                          color: isSelected
                              ? (isDark ? Colors.black : Colors.white)
                              : null,
                        ),
                      ),
                      selected: isSelected,
                      selectedColor: primaryColor,
                      onSelected: (val) {
                        if (val) setState(() => _currentType = type);
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 18),

            // Category Summary & Fixed Grant Highlight
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _currentType.title(widget.lang.langCode),
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _currentType.subtitle(widget.lang.langCode),
                      style: TextStyle(
                        fontSize: 14,
                        color: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.color
                            ?.withValues(alpha: 0.8),
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: primaryColor.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${widget.lang.t('fixedGrantLabel')}: ₱${_currentType.fixedAmount.toStringAsFixed(0)}',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),

            // Highlighted Preparation Guidance Box (High Contrast, 40+ Readable)
            Text(
              widget.lang.t('guidanceSectionTitle'),
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: highlightBg,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: highlightAccent.withValues(alpha: 0.45),
                  width: 1.5,
                ),
              ),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      width: 6,
                      decoration: BoxDecoration(
                        color: highlightAccent,
                        borderRadius: const BorderRadius.horizontal(
                          left: Radius.circular(12),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.lightbulb_rounded,
                                    color: highlightAccent, size: 22),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    widget.lang.t('officeHeader'),
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: highlightAccent,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              widget.lang.t('guidanceHighlightText'),
                              style: TextStyle(
                                fontSize: 15,
                                color: highlightTextColor,
                                height: 1.55,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Checklist of Documents
            Text(
              widget.lang.t('requirementsTitle'),
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...docs.asMap().entries.map((entry) {
              final index = entry.key + 1;
              final docName = entry.value;
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: primaryColor,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            '$index',
                            style: TextStyle(
                              color: isDark ? Colors.black : Colors.white,
                              fontSize: 14,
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
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _getDocumentDescription(docName),
                              style: TextStyle(
                                fontSize: 14,
                                color: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.color
                                    ?.withValues(alpha: 0.78),
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 16),

            // Data Privacy Notice
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.shield_outlined, size: 22, color: primaryColor),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        widget.lang.t('termsNotice'),
                        style: TextStyle(
                          fontSize: 13,
                          color: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.color
                              ?.withValues(alpha: 0.78),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getDocumentDescription(String doc) {
    if (doc.contains('Indigency')) {
      return 'Issued by your Barangay Hall certifying your residency and financial need.';
    } else if (doc.contains('Reseta') || doc.contains('Prescription')) {
      return 'Official prescription signed by the attending physician.';
    } else if (doc.contains('Hospital') || doc.contains('Medical')) {
      return 'Official billing statement or medical certificate from the hospital or clinic.';
    } else if (doc.contains('Death')) {
      return 'Civil registrar copy with official registry number.';
    } else if (doc.contains('Funeral')) {
      return 'Signed funeral contract showing service details and balance.';
    } else if (doc.contains('Registration') || doc.contains('Enrollment')) {
      return 'Current semester enrollment certificate or school assessment form.';
    } else if (doc.contains('Cedula')) {
      return 'Community Tax Certificate issued by your Barangay or Municipal Treasurer.';
    } else if (doc.contains('Referral')) {
      return 'Endorsement letter from your Barangay Captain or Barangay Affairs.';
    } else {
      return 'Valid government-issued ID (PhilSys, Voter\'s, Senior Citizen, Driver\'s License, or School ID).';
    }
  }
}
