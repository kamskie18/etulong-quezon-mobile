import 'package:flutter/material.dart';
import '../models/application.dart';

class TimelineWidget extends StatelessWidget {
  final ApplicationStatus currentStatus;
  final String langCode;

  const TimelineWidget({
    super.key,
    required this.currentStatus,
    required this.langCode,
  });

  @override
  Widget build(BuildContext context) {
    final steps = [
      ApplicationStatus.received,
      ApplicationStatus.underReview,
      ApplicationStatus.forVerification,
      ApplicationStatus.readyForRelease,
      ApplicationStatus.released,
    ];

    final currentStepIdx = currentStatus.stepIndex;

    return Column(
      children: List.generate(steps.length, (index) {
        final step = steps[index];
        final stepNumber = index + 1;
        final isPassed = stepNumber < currentStepIdx;
        final isCurrent = stepNumber == currentStepIdx;
        final isLast = index == steps.length - 1;

        Color circleBg;
        Color circleFg;
        Color lineColor;
        if (isPassed) {
          circleBg = const Color(0xFF0D5C75);
          circleFg = Colors.white;
          lineColor = const Color(0xFF0D5C75);
        } else if (isCurrent) {
          circleBg = const Color(0xFF148899);
          circleFg = Colors.white;
          lineColor = const Color(0xFFCBD5E1);
        } else {
          circleBg = const Color(0xFFE2E8F0);
          circleFg = const Color(0xFF94A3B8);
          lineColor = const Color(0xFFE2E8F0);
        }

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Circle & connector line
              Column(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: circleBg,
                      shape: BoxShape.circle,
                      border: isCurrent
                          ? Border.all(color: const Color(0xFFF39C12), width: 3)
                          : null,
                      boxShadow: isCurrent
                          ? [
                              BoxShadow(
                                color: const Color(0xFF148899).withOpacity(0.3),
                                blurRadius: 8,
                                spreadRadius: 2,
                              )
                            ]
                          : null,
                    ),
                    child: Center(
                      child: isPassed
                          ? const Icon(Icons.check, size: 20, color: Colors.white)
                          : Text(
                              '$stepNumber',
                              style: TextStyle(
                                color: circleFg,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                    ),
                  ),
                  if (!isLast)
                    Expanded(
                      child: Container(
                        width: 3,
                        color: lineColor,
                        margin: const EdgeInsets.symmetric(vertical: 4),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 16),
              // Step title & description
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(bottom: isLast ? 0 : 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              step.label(langCode),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: isCurrent
                                    ? FontWeight.bold
                                    : (isPassed
                                        ? FontWeight.w600
                                        : FontWeight.normal),
                                color: isCurrent
                                    ? Theme.of(context).colorScheme.primary
                                    : (isPassed
                                        ? null
                                        : Colors.grey),
                              ),
                            ),
                          ),
                          if (isCurrent)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFEF3C7),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Text(
                                'CURRENT',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFB45309),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        step.description(langCode),
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
