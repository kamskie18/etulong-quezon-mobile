import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'core/providers/app_state.dart';
import 'core/providers/language_provider.dart';
import 'core/providers/theme_provider.dart';
import 'features/onboarding/welcome_screen.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const ETulongQuezonApp());
}

class ETulongQuezonApp extends StatefulWidget {
  final AppState? appState;

  const ETulongQuezonApp({super.key, this.appState});

  @override
  State<ETulongQuezonApp> createState() => _ETulongQuezonAppState();
}

class _ETulongQuezonAppState extends State<ETulongQuezonApp> {
  late final AppState _appState;
  late final LanguageProvider _langProvider;
  late final ThemeProvider _themeProvider;

  @override
  void initState() {
    super.initState();
    _appState = widget.appState ?? AppState();
    _langProvider = LanguageProvider();
    _themeProvider = ThemeProvider();

    _appState.addListener(_rebuild);
    _langProvider.addListener(_rebuild);
    _themeProvider.addListener(_rebuild);
  }

  @override
  void dispose() {
    _appState.removeListener(_rebuild);
    _langProvider.removeListener(_rebuild);
    _themeProvider.removeListener(_rebuild);
    _appState.dispose();
    _langProvider.dispose();
    _themeProvider.dispose();
    super.dispose();
  }

  void _rebuild() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'eTulong-Quezon',
      debugShowCheckedModeBanner: false,
      themeMode: _themeProvider.themeMode,
      theme: ThemeProvider.lightTheme,
      darkTheme: ThemeProvider.darkTheme,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(_themeProvider.textScaleFactor),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: WelcomeScreen(
        appState: _appState,
        lang: _langProvider,
        theme: _themeProvider,
      ),
    );
  }
}
