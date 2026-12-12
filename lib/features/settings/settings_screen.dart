import 'package:flutter/material.dart';

import '../../core/providers/app_state.dart';
import '../../core/providers/language_provider.dart';
import '../../core/providers/theme_provider.dart';
import '../evaluation/sus_survey_screen.dart';
import '../auth/login_screen.dart';

class SettingsScreen extends StatelessWidget {
  final AppState appState;
  final LanguageProvider lang;
  final ThemeProvider theme;
  final bool showAppBar;

  const SettingsScreen({
    super.key,
    required this.appState,
    required this.lang,
    required this.theme,
    this.showAppBar = true,
  });

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    final body = SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User Profile Summary Card
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: primaryColor.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        appState.currentUserName.isNotEmpty
                            ? appState.currentUserName[0]
                            : 'U',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: primaryColor,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          appState.currentUserName,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          appState.currentUserMobile,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Brgy. ${appState.currentUserBarangay}, Quezon',
                          style: TextStyle(
                            fontSize: 12,
                            color: primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          Text(
            lang.t('settings'),
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          // Language Selector
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.translate_rounded, color: primaryColor),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          lang.t('language'),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ...AppLanguage.values.map((l) {
                    return RadioListTile<AppLanguage>(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      value: l,
                      groupValue: lang.currentLanguage,
                      title: Text(
                        l.displayName,
                        style: const TextStyle(fontSize: 15),
                      ),
                      onChanged: (val) {
                        if (val != null) lang.setLanguage(val);
                      },
                    );
                  }),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Dark / Light Mode
          Card(
            margin: EdgeInsets.zero,
            child: SwitchListTile(
              secondary: Icon(
                theme.isDarkMode
                    ? Icons.dark_mode_outlined
                    : Icons.light_mode_outlined,
                color: primaryColor,
              ),
              title: Text(
                theme.isDarkMode ? lang.t('darkMode') : lang.t('lightMode'),
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              value: theme.isDarkMode,
              onChanged: (val) => theme.toggleTheme(val),
            ),
          ),
          const SizedBox(height: 12),

          // 40+ / Senior Large Text Mode
          Card(
            margin: EdgeInsets.zero,
            child: SwitchListTile(
              secondary: const Icon(
                Icons.text_fields_rounded,
                color: Color(0xFFD97706),
              ),
              title: Text(
                lang.t('seniorFriendly'),
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Text(
                lang.t('seniorFriendlyDesc'),
                style: const TextStyle(fontSize: 12),
              ),
              value: theme.isSeniorMode,
              onChanged: (val) => theme.toggleSeniorMode(val),
            ),
          ),
          const SizedBox(height: 12),

          // SUS Survey
          Card(
            margin: EdgeInsets.zero,
            child: ListTile(
              leading: Icon(Icons.rate_review_outlined, color: primaryColor),
              title: Text(
                lang.t('usabilitySurvey'),
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Text(
                lang.t('usabilitySurveyDesc'),
                style: const TextStyle(fontSize: 12),
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SusSurveyScreen(
                      appState: appState,
                      lang: lang,
                      theme: theme,
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 24),

          // Sign Out Button
          OutlinedButton.icon(
            icon: const Icon(Icons.logout_rounded),
            label: Text(lang.t('signOut')),
            onPressed: () async {
              await appState.logout();
              if (!context.mounted) return;
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      LoginScreen(appState: appState, lang: lang, theme: theme),
                ),
                (route) => false,
              );
            },
          ),
          const SizedBox(height: 24),

          // Credits Card
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'eTulong-Quezon • Quezon, Bukidnon',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Central Mindanao University — Group IT3B-05\nFrancis Roy Veranda • Nicolle Jan Bustamante • Kamil Cairbre Cloma',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    if (!showAppBar) return body;

    return Scaffold(
      appBar: AppBar(title: Text(lang.t('settings'))),
      body: body,
    );
  }
}
