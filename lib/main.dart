import 'app_data.dart';
import 'home_page.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_configuration.dart';
import 'setup_required_page.dart';
import 'auth_gate.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (showcaseDemo) {
    runApp(const MyApp(home: HomePage()));
    return;
  }
  final options = firebaseOptionsFrom(localFirebaseValues);
  if (options == null) {
    runApp(const MyApp());
    return;
  }
  try {
    await Firebase.initializeApp(options: options);
    runApp(const MyApp(home: AuthGate()));
  } on FirebaseException {
    runApp(const MyApp(home: SetupRequiredPage(initializationFailed: true)));
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.home = const SetupRequiredPage()});
  final Widget home;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Project Rebuild',
      debugShowCheckedModeBanner: false,

      // --- THIS IS YOUR NEW "FIRE" DARK THEME ---
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212), // Main background
        cardColor: const Color(0xFF1E1E1E), // Card background
        primaryColor: Colors.orange, // Accent color
        // App Bar Theme
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF121212), // Match screen
          elevation: 0,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        // Bottom Nav Bar Theme
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFF1E1E1E),
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
        ),

        // --- THIS IS THE FIX ---
        // Card Theme
        cardTheme: CardThemeData(
          // <-- Changed from CardTheme
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        // --- END OF FIX ---

        // Button Theme
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange, // Accent color
            foregroundColor: Colors.black, // Text color
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
        ),

        // Text Field Theme
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12.0)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.orange),
            borderRadius: BorderRadius.all(Radius.circular(12.0)),
          ),
          labelStyle: TextStyle(color: Colors.grey),
        ),
      ),

      // --- END OF THEME ---
      home: home,
    );
  }
}
