import 'package:flutter/material.dart';
import '../../../core/models/faq_item.dart';
import '../../../core/providers/language_provider.dart';
import '../../../core/providers/theme_provider.dart';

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
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lang.t('faqsTitle')),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: 'Search...',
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

            if (_filteredFaqs.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: Text(
                    widget.lang.t('noApplicationsFound'),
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
                    leading: Icon(Icons.help_outline_rounded,
                        color: primaryColor),
                    title: Text(
                      faq.getQuestion(widget.lang.langCode),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      faq.category,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[500],
                      ),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
                        child: Text(
                          faq.getAnswer(widget.lang.langCode),
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),

            const SizedBox(height: 20),
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.support_agent_rounded,
                        size: 30, color: primaryColor),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.lang.t('officeHeader'),
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Ground Floor, Quezon Municipal Hall, Poblacion (Mon–Fri, 8:00 AM – 5:00 PM)',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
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
}
