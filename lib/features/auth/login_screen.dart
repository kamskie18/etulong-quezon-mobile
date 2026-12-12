import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../core/providers/app_state.dart';
import '../../core/providers/language_provider.dart';
import '../../core/providers/theme_provider.dart';
import '../constituent/screens/constituent_dashboard.dart';
import '../staff/screens/staff_dashboard.dart';
import '../admin/screens/admin_dashboard.dart';
import 'sign_up_screen.dart';
import 'widgets/quick_fill_accounts_card.dart';

class LoginScreen extends StatefulWidget {
  final AppState appState;
  final LanguageProvider lang;
  final ThemeProvider theme;

  const LoginScreen({
    super.key,
    required this.appState,
    required this.lang,
    required this.theme,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _mobileController = TextEditingController(text: '09171234567');
  final _passwordController = TextEditingController(text: 'password123');
  bool _obscurePassword = true;
  bool _isSubmitting = false;
  String? _errorMessage;

  @override
  void dispose() {
    _mobileController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _fillDemoCredentials(String mobile, String password) {
    setState(() {
      _mobileController.text = mobile;
      _passwordController.text = password;
      _errorMessage = null;
    });
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    UserAccount? account;
    try {
      account = await widget.appState.login(
        _mobileController.text.trim(),
        _passwordController.text,
      );
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _errorMessage = switch (error.code) {
          'user-not-found' ||
          'wrong-password' ||
          'invalid-credential' => widget.lang.t('invalidCredentials'),
          'network-request-failed' => widget.lang.t('signInFailed'),
          _ => widget.lang.t('invalidCredentials'),
        };
      });
      return;
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _errorMessage = widget.lang.t('signInFailed');
      });
      return;
    }

    if (!mounted) return;
    setState(() => _isSubmitting = false);

    if (account == null) {
      setState(() {
        _errorMessage = widget.lang.t('invalidCredentials');
      });
      return;
    }

    final nextScreen = switch (account.role) {
      UserRole.constituent => ConstituentDashboard(
        appState: widget.appState,
        lang: widget.lang,
        theme: widget.theme,
      ),
      UserRole.staff => StaffDashboard(
        appState: widget.appState,
        lang: widget.lang,
        theme: widget.theme,
      ),
      UserRole.admin => AdminDashboard(
        appState: widget.appState,
        lang: widget.lang,
        theme: widget.theme,
      ),
    };

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => nextScreen),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lang.t('loginTitle')),
        actions: [
          PopupMenuButton<AppLanguage>(
            tooltip: widget.lang.t('language'),
            icon: const Icon(Icons.translate),
            onSelected: (val) => widget.lang.setLanguage(val),
            itemBuilder: (ctx) => const [
              PopupMenuItem(
                value: AppLanguage.cebuano,
                child: Text('Cebuano / Binisaya'),
              ),
              PopupMenuItem(
                value: AppLanguage.filipino,
                child: Text('Filipino / Tagalog'),
              ),
              PopupMenuItem(value: AppLanguage.english, child: Text('English')),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),
                Text(
                  widget.lang.t('appName'),
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  widget.lang.t('loginSubtitle'),
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey[600],
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 24),
                if (_errorMessage != null) ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.red.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.red.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.error_outline, color: Colors.red),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            _errorMessage!,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                Text(
                  widget.lang.t('loginIdentifier'),
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _mobileController,
                  keyboardType: TextInputType.emailAddress,
                  style: const TextStyle(fontSize: 16),
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.person_outline_rounded),
                    hintText: '09171234567 or name@example.com',
                  ),
                  validator: (val) => (val == null || val.trim().isEmpty)
                      ? 'Enter your mobile number or email address.'
                      : null,
                ),
                const SizedBox(height: 18),
                Text(
                  widget.lang.t('password'),
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  style: const TextStyle(fontSize: 16),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.lock_outline_rounded),
                    hintText: '••••••••',
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                      onPressed: () {
                        setState(() => _obscurePassword = !_obscurePassword);
                      },
                    ),
                  ),
                  validator: (val) => (val == null || val.isEmpty)
                      ? 'Please enter your password'
                      : null,
                ),
                const SizedBox(height: 26),
                ElevatedButton(
                  onPressed: _isSubmitting ? null : _handleLogin,
                  child: _isSubmitting
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: Colors.white,
                          ),
                        )
                      : Text(widget.lang.t('loginButton')),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  icon: const Icon(Icons.person_add_alt_1_outlined),
                  label: Text(widget.lang.t('createAccount')),
                  onPressed: _isSubmitting
                      ? null
                      : () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => SignUpScreen(
                                appState: widget.appState,
                                lang: widget.lang,
                                theme: widget.theme,
                              ),
                            ),
                          );
                        },
                ),
                const SizedBox(height: 28),
                QuickFillAccountsCard(
                  lang: widget.lang,
                  activeMobile: _mobileController.text.trim(),
                  onSelectCredentials: _fillDemoCredentials,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
