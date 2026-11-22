import 'package:flutter/material.dart';
import '../../models/faq_item.dart';
import '../../providers/language_provider.dart';
import '../../providers/theme_provider.dart';

class FaqScreen extends StatefulWidget {
  final LanguageProvider lang;
  final ThemeProvider theme;

  const FaqScreen({
    super.key,
    required this.lang,
    required this.theme,
  });

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  final _searchController = TextEditingController();
  List<FaqItem> _allFaqs = [];
  List<FaqItem> _filteredFaqs = [];

  @override
  void initState() {
    super.initState();
    _allFaqs = FaqRepository.getDefaultFaqs();
    _filteredFaqs = _allFaqs;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filter(String query) {
    final lang = widget.lang.langCode;
    setState(() {
      if (query.trim().isEmpty) {
        _filteredFaqs = _allFaqs;
      } else {
        final q = query.toLowerCase();
        _filteredFaqs = _allFaqs.where((f) {
          final questionText = f.getQuestion(lang).toLowerCase();
          final answerText = f.getAnswer(lang).toLowerCase();
          return questionText.contains(q) || answerText.contains(q);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lang.t('faqsTitle')),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Slide 4 Disclaimer Banner
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF6B21A8).withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF6B21A8).withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.verified_outlined,
                      color: Color(0xFF6B21A8), size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Predefined Official Municipal FAQ Support',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF6B21A8),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Ang mga tubag gipang-aprobahan sa Office of Barangay Affairs aron masiguro ang katin-aw ug katukma sa impormasyon.',
                          style: TextStyle(fontSize: 11, color: Colors.grey[700]),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Search Bar
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: 'Pangita og pangutana (Search FAQ)...',
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _filter('');
                        },
                      )
                    : null,
              ),
              onChanged: _filter,
            ),
            const SizedBox(height: 20),

            Text(
              'Mga Pangutana ug Tubag (${_filteredFaqs.length}):',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            if (_filteredFaqs.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: Text(
                    'Walay nakit-an nga FAQ nga motakdo sa imong gipangita.',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ),
              )
            else
              ..._filteredFaqs.map((faq) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ExpansionTile(
                    shape: const Border(),
                    collapsedShape: const Border(),
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0D5C75).withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.question_answer_outlined,
                          size: 18, color: Color(0xFF0D5C75)),
                    ),
                    title: Text(
                      faq.getQuestion(widget.lang.langCode),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      faq.category,
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[500],
                      ),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                        child: Text(
                          faq.getAnswer(widget.lang.langCode),
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[700],
                            height: 1.45,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),

            const SizedBox(height: 24),
            // Contact Escalation Office Box (Chapter 1 & 2 requirement)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).cardTheme.color,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.grey.withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.support_agent,
                      size: 32, color: Color(0xFF0D5C75)),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Need Human Assistance? (Pakigkita sa Kawani)',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Bisitaha ang Office of Barangay Affairs sa Munisipyo sa Quezon, Bukidnon (Lunes hangtod Biyernes 8AM-5PM).',
                          style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                        ),
                      ],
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
}
