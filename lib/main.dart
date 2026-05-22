import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'core/app_state.dart';
import 'screens/onboarding/welcome_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/mobile_app_frame.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const BubbleApp());
}

class BubbleApp extends StatefulWidget {
  const BubbleApp({super.key});

  @override
  State<BubbleApp> createState() => _BubbleAppState();
}

class _BubbleAppState extends State<BubbleApp> {
  @override
  void initState() {
    super.initState();
    appState.addListener(_rebuild);
  }

  @override
  void dispose() {
    appState.removeListener(_rebuild);
    super.dispose();
  }

  void _rebuild() => setState(() {});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bubble',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: appState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.noScaling,
          ),
          child: MobileAppFrame(child: child ?? const SizedBox.shrink()),
        );
      },
      home: const WelcomeScreen(),
    );
  }
}
