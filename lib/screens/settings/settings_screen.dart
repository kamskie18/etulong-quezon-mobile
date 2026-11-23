import 'package:flutter/material.dart';
import '../../providers/app_state.dart';
import '../../providers/language_provider.dart';
import '../../providers/theme_provider.dart';
import '../constituent/constituent_dashboard.dart';
import '../staff/staff_dashboard.dart';
import '../admin/admin_dashboard.dart';
import '../evaluation/sus_survey_screen.dart';
import '../welcome_screen.dart';

class SettingsScreen extends StatelessWidget {
  final AppState appState;
  final LanguageProvider lang;
  final ThemeProvider theme;

  const SettingsScreen({
    super.key,
    required this.appState,
    required this.lang,
    required this.theme,
  });

  void _showRoleSwitchDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(lang.t('switchRole')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.person, color: Color(0xFF0D5C75)),
              title: Text(lang.t('roleConstituent')),
              subtitle: const Text('Juan Dela Cruz (Resident)'),
              onTap: () {
                Navigator.pop(ctx);
                appState.switchRole(UserRole.constituent);
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ConstituentDashboard(
                      appState: appState,
                      lang: lang,
                      theme: theme,
                    ),
                  ),
                  (route) => false,
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.badge, color: Color(0xFFE67E22)),
              title: Text(lang.t('roleStaff')),
              subtitle: const Text('Francis Roy Veranda (Barangay Affairs)'),
              onTap: () {
                Navigator.pop(ctx);
                appState.switchRole(UserRole.staff);
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => StaffDashboard(
                      appState: appState,
                      lang: lang,
                      theme: theme,
                    ),
                  ),
                  (route) => false,
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.admin_panel_settings,
                  color: Color(0xFFC0392B)),
              title: Text(lang.t('roleAdmin')),
              subtitle: const Text('Kamil Cairbre Cloma (Admin)'),
              onTap: () {
                Navigator.pop(ctx);
                appState.switchRole(UserRole.admin);
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AdminDashboard(
                      appState: appState,
                      lang: lang,
                      theme: theme,
                    ),
                  ),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(lang.t('profile')),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Current User Info Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Theme.of(context).cardTheme.color,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.withOpacity(0.2)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D5C75).withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        appState.currentUserName.isNotEmpty
                            ? appState.currentUserName[0]
                            : 'U',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0D5C75),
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
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Mobile: ${appState.currentUserMobile}',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Quezon, Bukidnon (Barangay ${appState.currentUserBarangay})',
                          style: const TextStyle(
                            fontSize: 11,
                            color: Color(0xFF0D5C75),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Preferences Section
            const Text(
              'Settings & Preferences',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // Language Selector Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.language, color: Color(0xFF0D5C75)),
                        const SizedBox(width: 10),
                        Text(
                          lang.t('language'),
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ...AppLanguage.values.map((l) {
                      final isSelected = lang.currentLanguage == l;
                      return RadioListTile<AppLanguage>(
                        dense: true,
                        value: l,
                        groupValue: lang.currentLanguage,
                        title: Text(
                          l.displayName,
                          style: TextStyle(
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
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

            // Theme (Dark / Light) Switcher Card
            Card(
              child: SwitchListTile(
                secondary: Icon(
                  theme.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  color: const Color(0xFF0D5C75),
                ),
                title: Text(
                  theme.isDarkMode
                      ? lang.t('darkMode')
                      : lang.t('lightMode'),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text('Toggle between dark and light themes'),
                value: theme.isDarkMode,
                onChanged: (val) => theme.toggleTheme(val),
              ),
            ),
            const SizedBox(height: 12),

            // Senior-Friendly Large Text Magnifier Mode
            Card(
              child: SwitchListTile(
                secondary: const Icon(
                  Icons.text_fields_rounded,
                  color: Color(0xFFE67E22),
                ),
                title: Text(
                  lang.t('seniorFriendly'),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text(
                  'Enlarges fonts for older constituents and enhanced accessibility',
                  style: TextStyle(fontSize: 11),
                ),
                value: theme.isSeniorMode,
                onChanged: (val) => theme.toggleSeniorMode(val),
              ),
            ),
            const SizedBox(height: 12),

            // In-App SUS Usability Survey (Thesis Appendix E)
            Card(
              child: ListTile(
                leading: const Icon(Icons.rate_review_outlined,
                    color: Color(0xFF0D5C75)),
                title: const Text(
                  'Take Usability Survey (SUS Test)',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  'Thesis Appendix E 10-item System Usability Scale instrument',
                  style: TextStyle(fontSize: 11),
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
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

            // Role Switcher for Demo
            const Text(
              'Demo & Defense Controls',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              icon: const Icon(Icons.swap_horiz_rounded),
              label: Text(lang.t('switchRole')),
              onPressed: () => _showRoleSwitchDialog(context),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              icon: const Icon(Icons.logout),
              label: Text(lang.t('signOut')),
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => WelcomeScreen(lang: lang, theme: theme),
                  ),
                  (route) => false,
                );
              },
            ),
            const SizedBox(height: 28),

            // Academic Credits & Thesis Metadata
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).cardTheme.color,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.withOpacity(0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'eTulong-Quezon Research Project',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0D5C75),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'ITSD81 Mobile Application Development\nCentral Mindanao University (CMU)',
                    style: TextStyle(fontSize: 12, height: 1.4),
                  ),
                  const Divider(height: 16),
                  const Text(
                    'Researchers / Developers (Group IT3B-05):',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '• Francis Roy Veranda (BSIT 3B)\n• Nicolle Jan P. Bustamante (BSIT 3C)\n• Kamil Cairbre A. Cloma (BSIT 3C)',
                    style: TextStyle(fontSize: 11, height: 1.4),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Partner Office: Office of Barangay Affairs\nMunicipality of Quezon, Bukidnon',
                    style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
