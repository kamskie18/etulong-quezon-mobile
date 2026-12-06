import 'package:flutter/material.dart';
import '../../../core/providers/language_provider.dart';

/// Quick-fill credentials card for testing Resident, Staff, and Admin roles before Firebase Auth.
class QuickFillAccountsCard extends StatelessWidget {
  final LanguageProvider lang;
  final String activeMobile;
  final void Function(String mobile, String password) onSelectCredentials;

  const QuickFillAccountsCard({
    super.key,
    required this.lang,
    required this.activeMobile,
    required this.onSelectCredentials,
  });

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: primaryColor.withValues(alpha: 0.25),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            lang.t('quickFillTitle'),
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: primaryColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            lang.t('quickFillSubtitle'),
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _RoleQuickFillButton(
                  label: lang.t('roleConstituent'),
                  icon: Icons.person_outline,
                  color: const Color(0xFF0D5C75),
                  isActive: activeMobile == '09171234567',
                  onTap: () => onSelectCredentials('09171234567', 'password123'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _RoleQuickFillButton(
                  label: lang.t('roleStaff'),
                  icon: Icons.badge_outlined,
                  color: const Color(0xFFD97706),
                  isActive: activeMobile == '09198882026',
                  onTap: () => onSelectCredentials('09198882026', 'password123'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _RoleQuickFillButton(
                  label: lang.t('roleAdmin'),
                  icon: Icons.admin_panel_settings_outlined,
                  color: const Color(0xFFB91C1C),
                  isActive: activeMobile == '09229995555',
                  onTap: () => onSelectCredentials('09229995555', 'password123'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RoleQuickFillButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final bool isActive;
  final VoidCallback onTap;

  const _RoleQuickFillButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
        decoration: BoxDecoration(
          color: isActive ? color.withValues(alpha: 0.12) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isActive ? color : Colors.grey.withValues(alpha: 0.35),
            width: isActive ? 1.8 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: isActive ? color : Colors.grey[600], size: 22),
            const SizedBox(height: 6),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                color: isActive ? color : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
