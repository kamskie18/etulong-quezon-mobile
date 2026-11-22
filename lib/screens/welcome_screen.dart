import 'package:flutter/material.dart';
import '../providers/language_provider.dart';
import '../providers/theme_provider.dart';
import 'login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  final LanguageProvider lang;
  final ThemeProvider theme;

  const WelcomeScreen({
    super.key,
    required this.lang,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Top Language Selector & Municipality Tag
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0D5C75).withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.account_balance,
                          color: Color(0xFF0D5C75),
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            lang.t('municipalityHeader'),
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0D5C75),
                            ),
                          ),
                          Text(
                            lang.t('officeHeader'),
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  PopupMenuButton<AppLanguage>(
                    icon: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.language, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            lang.currentLanguage.shortName,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    onSelected: (val) => lang.setLanguage(val),
                    itemBuilder: (ctx) => [
                      const PopupMenuItem(
                        value: AppLanguage.cebuano,
                        child: Text('Cebuano / Binisaya'),
                      ),
                      const PopupMenuItem(
                        value: AppLanguage.filipino,
                        child: Text('Filipino / Tagalog'),
                      ),
                      const PopupMenuItem(
                        value: AppLanguage.english,
                        child: Text('English'),
                      ),
                    ],
                  ),
                ],
              ),

              // Center Hero (Matching Presentation Slide 1 & 5 Icon)
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D5C75).withOpacity(0.08),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Icon(
                            Icons.volunteer_activism,
                            size: 90,
                            color: const Color(0xFF0D5C75),
                          ),
                          Positioned(
                            top: 28,
                            child: Icon(
                              Icons.favorite,
                              size: 34,
                              color: const Color(0xFFE67E22),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  Text(
                    lang.t('appName'),
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      letterSpacing: -0.5,
                      color: Color(0xFF0D5C75),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF148899).withOpacity(0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Mobile Application',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF148899),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    lang.t('welcomeTagline'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      lang.t('welcomeSubtitle'),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),

              // Bottom Button & Terms
              Column(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LoginScreen(
                            lang: lang,
                            theme: theme,
                          ),
                        ),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(lang.t('welcomeGetStarted')),
                        const SizedBox(width: 8),
                        const Icon(Icons.arrow_forward),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    lang.t('termsNotice'),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey[500],
                    ),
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
