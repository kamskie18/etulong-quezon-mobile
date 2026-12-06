import 'package:flutter/material.dart';
import '../../../core/models/application.dart';
import '../../../core/providers/app_state.dart';
import '../../../core/providers/language_provider.dart';
import '../../../core/providers/theme_provider.dart';
import '../../../core/widgets/app_header.dart';
import 'requirements_guidance_screen.dart';
import 'new_application_screen.dart';

class AssistanceCategoriesScreen extends StatelessWidget {
  final AppState appState;
  final LanguageProvider lang;
  final ThemeProvider theme;

  const AssistanceCategoriesScreen({
    super.key,
    required this.appState,
    required this.lang,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final categories = AssistanceType.values;

    return Scaffold(
      appBar: AppHeader(
        title: lang.t('selectCategory'),
        subtitle: lang.t('chooseCategorySubtitle'),
        showBack: true,
        appState: appState,
        lang: lang,
        theme: theme,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(height: 14),
        itemBuilder: (context, index) {
          final type = categories[index];
          return _buildCategoryCard(context, type);
        },
      ),
    );
  }

  Widget _buildCategoryCard(BuildContext context, AssistanceType type) {
    IconData icon;
    Color color;

    switch (type) {
      case AssistanceType.cashAssistance:
        icon = Icons.payments_outlined;
        color = const Color(0xFF0D5C75);
        break;
      case AssistanceType.medicalAssistance:
        icon = Icons.medical_services_outlined;
        color = const Color(0xFF0284C7);
        break;
      case AssistanceType.educationalAssistance:
        icon = Icons.school_outlined;
        color = const Color(0xFF15803D);
        break;
      case AssistanceType.burialAssistance:
        icon = Icons.volunteer_activism_outlined;
        color = const Color(0xFF7E22CE);
        break;
      case AssistanceType.otherAssistance:
        icon = Icons.handshake_outlined;
        color = const Color(0xFFD97706);
        break;
    }

    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _showActionBottomSheet(context, type),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          type.title(lang.langCode),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '₱${type.fixedAmount.toStringAsFixed(0)}',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: color,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      type.subtitle(lang.langCode),
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right_rounded, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  void _showActionBottomSheet(BuildContext context, AssistanceType type) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                '${type.title(lang.langCode)} — ₱${type.fixedAmount.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                lang.t('fixedGrantNote'),
                style: TextStyle(fontSize: 13, color: Colors.grey[600]),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                icon: const Icon(Icons.assignment_turned_in_outlined),
                label: Text(lang.t('requirementsTitle')),
                onPressed: () {
                  Navigator.pop(ctx);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => RequirementsGuidanceScreen(
                        lang: lang,
                        theme: theme,
                        selectedType: type,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                icon: const Icon(Icons.send_rounded),
                label: Text(lang.t('applyNow')),
                onPressed: () {
                  Navigator.pop(ctx);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => NewApplicationScreen(
                        appState: appState,
                        lang: lang,
                        theme: theme,
                        preselectedType: type,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }
}
