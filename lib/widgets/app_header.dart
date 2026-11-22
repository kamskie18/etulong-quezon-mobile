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
  Size get preferredSize => const Size.fromHeight(68);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: showBack,
      titleSpacing: showBack ? 0 : 16,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(width: 8),
              _buildRoleChip(context),
            ],
          ),
          if (subtitle != null)
            Text(
              subtitle!,
              style: TextStyle(
                fontSize: 11,
                color: Colors.white.withOpacity(0.85),
                fontWeight: FontWeight.w400,
              ),
            ),
        ],
      ),
      actions: [
        if (actions != null) ...actions!,
        // Quick Language Switcher Dropdown
        PopupMenuButton<AppLanguage>(
          tooltip: 'Select Language',
          icon: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.18),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.language, size: 16, color: Colors.white),
                const SizedBox(width: 4),
                Text(
                  lang.currentLanguage.shortName.substring(0, 3).toUpperCase(),
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          onSelected: (AppLanguage selected) {
            lang.setLanguage(selected);
          },
          itemBuilder: (context) => [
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
        // Dark/Light Mode Switch
        IconButton(
          tooltip: theme.isDarkMode ? 'Light Mode' : 'Dark Mode',
          icon: Icon(
            theme.isDarkMode ? Icons.light_mode : Icons.dark_mode,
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

  Widget _buildRoleChip(BuildContext context) {
    String label = '';
    Color color = Colors.white;

    switch (appState.currentRole) {
      case UserRole.constituent:
        label = 'Resident';
        color = const Color(0xFF6EE7B7);
        break;
      case UserRole.staff:
        label = 'Staff';
        color = const Color(0xFFFDE047);
        break;
      case UserRole.admin:
        label = 'Admin';
        color = const Color(0xFFFCA5A5);
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(0.25),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color, width: 1),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
