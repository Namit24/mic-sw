import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
// import 'screens/dashboard_screen.dart'; // No longer starting here
import 'screens/login_screen.dart';      // <--- IMPORT THIS

void main() {
  runApp(const MicSwApp());
}

class MicSwApp extends StatelessWidget {
  const MicSwApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Factory Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF2F0E9),
        
        // Global Font
        textTheme: GoogleFonts.interTextTheme(
          Theme.of(context).textTheme,
        ).apply(
          bodyColor: const Color(0xFF2D2A26),
          displayColor: const Color(0xFF2D2A26),
        ),
        
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF2D2A26),    
          secondary: Color(0xFF15803D),  
          surface: Colors.white,
          error: Color(0xFFB91C1C),      
          tertiary: Color(0xFFB45309),   
        ),
      ),
      // CHANGE THIS LINE:
      home: const LoginScreen(), 
    );
  }
}