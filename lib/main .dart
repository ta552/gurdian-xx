
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:mn/shared/auth/screens/login_screen.dart';
import 'package:mn/shared/auth/screens/register_screen.dart';
import 'package:mn/shared/colors/app_theme.dart';
import 'package:mn/shared/splash/splach_screen.dart';
import 'package:mn/shared/widgets/buttom_navigation_bar.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp();
  } catch (e) {
    // If app already exists, use the existing one
    if (e.toString().contains('duplicate-app')) {
      Firebase.app(); // Get the default app
    } else {
      print('Firebase initialization error: $e');
    }
  }

  /// Check onboarding status from SharedPreferences
  final prefs = await SharedPreferences.getInstance();
  final bool onboardingCompleted =
      prefs.getBool('onboarding_completed') ?? false;

  /// Run app
  runApp(MyApp(onboardingCompleted: onboardingCompleted));
}

class MyApp extends StatelessWidget {
  final bool onboardingCompleted;

  const MyApp({super.key, required this.onboardingCompleted});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      /// App theme
      theme: AppTheme.lightTheme,

      /// First screen
      home: SplashScreen(goToHomeDirectly: onboardingCompleted),

      /// App routes
      routes: {
        '/login': (context) => LoginScreen(),
        '/register': (context) => RegisterScreen(),
        '/home': (context) => MainScreen(),
      },
    );
  }
}
