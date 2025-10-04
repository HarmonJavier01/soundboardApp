import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);

  // Set status bar style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const SoundboardApp());
}

class SoundboardApp extends StatelessWidget {
  const SoundboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pro Soundboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
          brightness: Brightness.light,
        ),
        textTheme: GoogleFonts.interTextTheme(),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.transparent, // Changed to transparent
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: Color(0xFF2D3748),
        ),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
          brightness: Brightness.dark,
        ),
        textTheme: GoogleFonts.interTextTheme(
          ThemeData.dark().textTheme,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.transparent, // Changed to transparent
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
        ),
      ),
      themeMode: ThemeMode.system,
      home: const GradientScaffold(
        child: SplashScreen(),
      ),
    );
  }
}

/// Wrapper widget to apply gradient background to all screens
class GradientScaffold extends StatelessWidget {
  final Widget child;

  const GradientScaffold({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  const Color(0xFF1A202C), // Dark blue-gray
                  const Color(0xFF2D3748), // Lighter blue-gray
                  const Color(0xFF1A202C), // Dark blue-gray
                ]
              : [
                  const Color(0xFFF8F9FA), // Light gray
                  const Color(0xFFE9ECEF), // Medium gray
                  const Color(0xFFDEE2E6), // Darker gray
                ],
          stops: const [0.0, 0.5, 1.0],
        ),
      ),
      child: child,
    );
  }
}

/// Alternative: More Colorful Gradient Option
/// Replace GradientScaffold with this for vibrant colors
class ColorfulGradientScaffold extends StatelessWidget {
  final Widget child;

  const ColorfulGradientScaffold({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  const Color(0xFF0F2027), // Deep blue-black
                  const Color(0xFF203A43), // Blue-gray
                  const Color(0xFF2C5364), // Steel blue
                ]
              : [
                  const Color(0xFF667EEA), // Purple-blue
                  const Color(0xFF764BA2), // Purple
                  const Color(0xFFF093FB), // Pink
                ],
          stops: const [0.0, 0.5, 1.0],
        ),
      ),
      child: child,
    );
  }
}

/// Alternative: Purple Theme Gradient
/// Replace GradientScaffold with this for purple theme
class PurpleGradientScaffold extends StatelessWidget {
  final Widget child;

  const PurpleGradientScaffold({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  const Color(0xFF1A1A2E), // Dark purple-blue
                  const Color(0xFF16213E), // Navy blue
                  const Color(0xFF0F3460), // Deep blue
                ]
              : [
                  const Color(0xFF6C63FF), // Primary purple
                  const Color(0xFF5A52D5), // Medium purple
                  const Color(0xFF4A42B5), // Deep purple
                ],
          stops: const [0.0, 0.5, 1.0],
        ),
      ),
      child: child,
    );
  }
}
