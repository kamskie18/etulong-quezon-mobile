import 'package:flutter/material.dart';
import '../../core/models/evaluation_models.dart';
import '../../core/providers/app_state.dart';
import '../../core/providers/language_provider.dart';
import '../../core/providers/theme_provider.dart';

class SusSurveyScreen extends StatefulWidget {
  final AppState appState;
  final LanguageProvider lang;
  final ThemeProvider theme;

  const SusSurveyScreen({
    super.key,
    required this.appState,
    required this.lang,
    required this.theme,
  });

  @override
  State<SusSurveyScreen> createState() => _SusSurveyScreenState();
}

class _SusSurveyScreenState extends State<SusSurveyScreen> {
  final _codeController = TextEditingController();
  late String _role;
  final Map<int, int> _answers = {};

  @override
  void initState() {
    super.initState();
    _role = widget.appState.currentRole == UserRole.constituent
        ? 'Applicant'
        : 'Staff';
    final randomNum = 100 + widget.appState.susSubmissions.length + 1;
    _codeController.text = _role == 'Applicant' ? 'APP-$randomNum' : 'STF-$randomNum';

    // Default neutral answer 3 for all 10 questions
    for (int i = 1; i <= 10; i++) {
      _answers[i] = 3;
    }
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final submission = SusSubmission(
      participantCode: _codeController.text.trim().isEmpty
          ? 'ANON-001'
          : _codeController.text.trim(),
      role: _role,
      timestamp: DateTime.now(),
      responses: Map.from(_answers),
    );

    await widget.appState.addSusSubmission(submission);
    if (!mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: const [
            Icon(Icons.stars, color: Color(0xFFF39C12), size: 28),
            SizedBox(width: 10),
            Expanded(child: Text('SUS Evaluation Result')),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Thank you for testing eTulong-Quezon!',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF0D5C75).withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF0D5C75).withOpacity(0.2)),
              ),
              child: Column(
                children: [
                  const Text(
                    'CALCULATED SUS SCORE (Brooke 1996):',
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${submission.score.toStringAsFixed(1)} / 100',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0D5C75),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFDCFCE7),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      submission.adjectiveRating,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF15803D),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Participant Code: ${submission.participantCode} (${submission.role})\nRecorded in Municipal Evaluation Logs.',
              style: TextStyle(fontSize: 11, color: Colors.grey[600]),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            child: const Text('Complete Evaluation'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('System Usability Scale (SUS)'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Research Header (Appendix E)
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF0D5C75).withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF0D5C75).withOpacity(0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Thesis Appendix E: System Usability Scale Instrument',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0D5C75),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Standard 10-item instrument (Brooke, 1996; Bangor et al., 2009). Please rate each statement based on your immediate experience with eTulong-Quezon.',
                    style: TextStyle(fontSize: 11, color: Color(0xFF334155), height: 1.35),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Participant Code & Role
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _codeController,
                    decoration: const InputDecoration(
                      labelText: 'Participant Code',
                      hintText: 'e.g. APP-101',
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _role,
                    decoration: const InputDecoration(labelText: 'Role'),
                    items: const [
                      DropdownMenuItem(
                          value: 'Applicant', child: Text('Applicant')),
                      DropdownMenuItem(value: 'Staff', child: Text('Staff')),
                    ],
                    onChanged: (val) {
                      if (val != null) setState(() => _role = val);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Rating Scale Legend
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Wrap(
                spacing: 12,
                runSpacing: 4,
                alignment: WrapAlignment.spaceBetween,
                children: [
                  Text('1 = Strongly Disagree',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                  Text('3 = Neutral',
                      style: TextStyle(fontSize: 11, color: Colors.grey)),
                  Text('5 = Strongly Agree',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 10 SUS Questions
            ...SusQuestionsRepository.questions.map((q) {
              final currentVal = _answers[q.number] ?? 3;
              return Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardTheme.color,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${q.number}. ${q.getQuestion(widget.lang.langCode)}',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: List.generate(5, (idx) {
                        final score = idx + 1;
                        final isSelected = currentVal == score;
                        return ChoiceChip(
                          label: Text('$score'),
                          selected: isSelected,
                          selectedColor: const Color(0xFF0D5C75),
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : null,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                          onSelected: (val) {
                            if (val) {
                              setState(() => _answers[q.number] = score);
                            }
                          },
                        );
                      }),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 16),

            // Submit Button
            ElevatedButton.icon(
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('Calculate & Submit SUS Score'),
              onPressed: _submit,
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
