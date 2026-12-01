import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'auth_gate.dart';
import 'core/theme/app_theme.dart';
import 'widgets/glass_surface.dart';
import 'widgets/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final Future<void> _startup;

  @override
  void initState() {
    super.initState();
    _startup = _initialize();
  }

  Future<void> _initialize() async {
    final minimumDisplay = Future<void>.delayed(
      const Duration(milliseconds: 700),
    );
    await Firebase.initializeApp();
    await minimumDisplay;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'lilgym',
      theme: AppTheme.dark,
      debugShowCheckedModeBanner: false,
      builder: (context, child) => GlassBackground(child: child!),
      home: FutureBuilder<void>(
        future: _startup,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Scaffold(
              body: Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'Could not start LilGym. Close the app and try again.',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            );
          }
          if (snapshot.connectionState != ConnectionState.done) {
            return const SplashScreen();
          }
          return const AuthGate();
        },
      ),
    );
  }
}
