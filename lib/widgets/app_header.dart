import 'package:flutter/material.dart';
import '../providers/app_state.dart';
import '../providers/language_provider.dart';
import '../providers/theme_provider.dart';

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String? subtitle;
  final bool showBack;
  final List<Widget>? actions;
  final AppState appState;
  final LanguageProvider lang;
  final ThemeProvider theme;

  const AppHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.showBack = false,
    this.actions,
    required this.appState,
    required this.lang,
    required this.theme,
  });

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: showBack,
      titleSpacing: showBack ? 0 : 16,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Flexible(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -0.2,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _buildRoleChip(),
            ],
          ),
          if (subtitle != null)
            Text(
              subtitle!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                color: Colors.white.withValues(alpha: 0.85),
                fontWeight: FontWeight.w400,
              ),
            ),
        ],
      ),
      actions: [
        if (actions != null) ...actions!,
        PopupMenuButton<AppLanguage>(
          tooltip: lang.t('language'),
          icon: const Icon(Icons.translate, size: 20, color: Colors.white),
          onSelected: (AppLanguage selected) {
            lang.setLanguage(selected);
          },
          itemBuilder: (context) => const [
            PopupMenuItem(
              value: AppLanguage.cebuano,
              child: Text('Cebuano / Binisaya'),
            ),
            PopupMenuItem(
              value: AppLanguage.filipino,
              child: Text('Filipino / Tagalog'),
            ),
            PopupMenuItem(
              value: AppLanguage.english,
              child: Text('English'),
            ),
          ],
        ),
        IconButton(
          tooltip: theme.isDarkMode ? lang.t('lightMode') : lang.t('darkMode'),
          icon: Icon(
            theme.isDarkMode ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            size: 20,
            color: Colors.white,
          ),
          onPressed: () {
            theme.toggleTheme(!theme.isDarkMode);
          },
        ),
        const SizedBox(width: 4),
      ],
    );
  }

  Widget _buildRoleChip() {
    String label;
    Color color;

    switch (appState.currentRole) {
      case UserRole.constituent:
        label = lang.t('roleConstituent');
        color = const Color(0xFF6EE7B7);
        break;
      case UserRole.staff:
        label = lang.t('roleStaff');
        color = const Color(0xFFFDE047);
        break;
      case UserRole.admin:
        label = lang.t('roleAdmin');
        color = const Color(0xFFFCA5A5);
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.8), width: 1),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
