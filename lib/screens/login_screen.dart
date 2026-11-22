import 'package:flutter/material.dart';
import '../providers/app_state.dart';
import '../providers/language_provider.dart';
import '../providers/theme_provider.dart';
import 'constituent/constituent_dashboard.dart';
import 'staff/staff_dashboard.dart';
import 'admin/admin_dashboard.dart';

class LoginScreen extends StatefulWidget {
  final LanguageProvider lang;
  final ThemeProvider theme;

  const LoginScreen({
    super.key,
    required this.lang,
    required this.theme,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _mobileController = TextEditingController(text: '09171234567');
  final _passwordController = TextEditingController(text: '••••••••');
  UserRole _selectedRole = UserRole.constituent;

  @override
  void dispose() {
    _mobileController.disposeDispose();
    super.dispose();
  }

  void _handleLogin(AppState appState) {
    appState.switchRole(_selectedRole);

    Widget nextScreen;
    switch (_selectedRole) {
      case UserRole.constituent:
        nextScreen = ConstituentDashboard(
          appState: appState,
          lang: widget.lang,
          theme: widget.theme,
        );
        break;
      case UserRole.staff:
        nextScreen = StaffDashboard(
          appState: appState,
          lang: widget.lang,
          theme: widget.theme,
        );
        break;
      case UserRole.admin:
        nextScreen = AdminDashboard(
          appState: appState,
          lang: widget.lang,
          theme: widget.theme,
        );
        break;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => nextScreen),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Listen to AppState
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lang.t('demoLoginTitle')),
        actions: [
          PopupMenuButton<AppLanguage>(
            icon: const Icon(Icons.language),
            onSelected: (val) => widget.lang.setLanguage(val),
            itemBuilder: (ctx) => [
              const PopupMenuItem(
                value: AppLanguage.cebuano,
                child: Text('Cebuano'),
              ),
              const PopupMenuItem(
                value: AppLanguage.filipino,
                child: Text('Filipino'),
              ),
              const PopupMenuItem(
                value: AppLanguage.english,
                child: Text('English'),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Center(
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0D5C75).withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.lock_outline_rounded,
                        size: 48,
                        color: Color(0xFF0D5C75),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      widget.lang.t('appName'),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0D5C75),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.lang.t('demoLoginSubtitle'),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Role Selector Chips (Presentation & Defense Ready)
              Text(
                'Demo User Role:',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: _buildRoleSelector(
                      role: UserRole.constituent,
                      label: widget.lang.t('roleConstituent'),
                      icon: Icons.person_outline,
                      color: const Color(0xFF0D5C75),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildRoleSelector(
                      role: UserRole.staff,
                      label: widget.lang.t('roleStaff'),
                      icon: Icons.badge_outlined,
                      color: const Color(0xFFE67E22),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _buildRoleSelector(
                      role: UserRole.admin,
                      label: widget.lang.t('roleAdmin'),
                      icon: Icons.admin_panel_settings_outlined,
                      color: const Color(0xFFC0392B),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Mobile number field
              Text(
                widget.lang.t('mobileNumber'),
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _mobileController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.phone_android),
                  hintText: '0917-xxx-xxxx',
                ),
              ),
              const SizedBox(height: 16),

              // Password field
              Text(
                widget.lang.t('password'),
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.lock),
                  hintText: 'Enter password',
                ),
              ),
              const SizedBox(height: 28),

              // Login Button
              Builder(builder: (context) {
                return ElevatedButton(
                  onPressed: () {
                    final appState = AppState();
                    _handleLogin(appState);
                  },
                  child: Text(widget.lang.t('loginButton')),
                );
              }),
              const SizedBox(height: 16),

              // Senior citizen friendly tip
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFCBD5E1)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline, color: Color(0xFF0D5C75), size: 22),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Pahinumdom: Mahimo nimong gamiton ang bisan unsang role para sa pagsulay sa sistema.',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[700],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoleSelector({
    required UserRole role,
    required String label,
    required IconData icon,
    required Color color,
  }) {
    final isSelected = _selectedRole == role;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedRole = role;
          if (role == UserRole.constituent) {
            _mobileController.text = '09171234567';
          } else if (role == UserRole.staff) {
            _mobileController.text = '09198882026';
          } else {
            _mobileController.text = '09229995555';
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.12) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : Colors.grey.withOpacity(0.3),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? color : Colors.grey,
              size: 24,
            ),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? color : Colors.grey[700],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

extension on TextEditingController {
  void disposeDispose() {
    dispose();
  }
}
