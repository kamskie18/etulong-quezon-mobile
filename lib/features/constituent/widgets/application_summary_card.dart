import 'package:flutter/material.dart';
import '../../../core/models/application.dart';
import '../../../core/providers/language_provider.dart';
import '../../../core/widgets/status_badge.dart';

/// Reusable card displaying an application's reference number, category, fixed grant, and Step X of 5 progress.
class ApplicationSummaryCard extends StatelessWidget {
  final AssistanceApplication application;
  final LanguageProvider lang;
  final VoidCallback onTap;

  const ApplicationSummaryCard({
    super.key,
    required this.application,
    required this.lang,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 6,
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    application.referenceNumber,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  StatusBadge(
                    status: application.status,
                    langCode: lang.langCode,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                '${application.assistanceType.title(lang.langCode)} • ₱${application.requestedAmount.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${lang.t('stepLabel')} ${application.status.stepIndex} ${lang.t('ofSteps')} 5: ${application.status.label(lang.langCode)}',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: primaryColor,
                ),
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  value: application.status.stepIndex / 5.0,
                  minHeight: 6,
                  backgroundColor: Colors.grey.withValues(alpha: 0.18),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.calendar_today_outlined,
                      size: 14, color: Colors.grey[600]),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      '${application.dateSubmitted.month}/${application.dateSubmitted.day}/${application.dateSubmitted.year}',
                      style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                    ),
                  ),
                  Text(
                    lang.t('trackStatus'),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: primaryColor,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
