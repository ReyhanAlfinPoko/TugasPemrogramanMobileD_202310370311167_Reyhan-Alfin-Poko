import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/theater_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF243B55)),
      useMaterial3: true,
      textTheme: GoogleFonts.poppinsTextTheme(),
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cinema App',
      theme: theme,
      routes: {
        '/': (_) => const LoginScreen(),
        '/signup': (_) => const SignUpScreen(),
        '/theater': (_) => const TheaterScreen(),
      },
    );
  }
}
