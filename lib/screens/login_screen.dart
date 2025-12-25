import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dashboard_screen.dart'; // To navigate after login

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _bgLight = const Color(0xFFF2F0E9);
  final _primary = const Color(0xFF2D2A26);
  final _success = const Color(0xFF15803D);

  // --- CONTROLLERS ---
  final TextEditingController _idController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading = false;
  bool _isObscure = true;

  void _handleLogin() async {
    // 1. Check if empty
    if (_idController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter both ID and Password"), backgroundColor: Colors.red),
      );
      return;
    }

    setState(() => _isLoading = true);
    
    // Simulate network request duration
    await Future.delayed(1.seconds);
    
    if (!mounted) return;

    // 2. HARDCODED CREDENTIAL CHECK
    if (_idController.text == "admin" && _passwordController.text == "1234") {
       // Success! Navigate to Dashboard
       Navigator.pushReplacement(
        context, 
        MaterialPageRoute(builder: (context) => const DashboardScreen())
      );
    } else {
      // Failure
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid Credentials. Try admin / 1234"), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgLight,
      body: Stack(
        children: [
          // Background Decor
          Positioned(
            top: -100, right: -100,
            child: Container(
              width: 300, height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey.withOpacity(0.1), width: 40),
              ),
            ),
          ),
          Positioned(
            bottom: -50, left: -50,
            child: Container(
              width: 200, height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _primary.withOpacity(0.05),
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Spacer(),
                  
                  // --- HEADER ---
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: _primary, borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.precision_manufacturing, color: Colors.white, size: 32),
                  ).animate().scale(curve: Curves.elasticOut, duration: 600.ms),
                  
                  const SizedBox(height: 24),
                  
                  Text("Factory\nControl System", 
                    style: GoogleFonts.inter(fontSize: 32, fontWeight: FontWeight.w800, color: _primary, height: 1.1)
                  ).animate().fadeIn().slideX(begin: -0.2),
                  
                  const SizedBox(height: 8),
                  Text("Enter your credentials to access the floor.", 
                    style: GoogleFonts.inter(fontSize: 14, color: Colors.grey[600])
                  ).animate().fadeIn(delay: 200.ms),

                  const SizedBox(height: 48),

                  // --- INPUT FIELDS (Now using controllers) ---
                  _buildTextField("Operator ID", Icons.badge_outlined, false, _idController),
                  const SizedBox(height: 16),
                  _buildTextField("Password", Icons.lock_outline, true, _passwordController),
                  
                  const SizedBox(height: 24),

                  // --- ACTIONS ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Forgot Password?", style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: Colors.grey[500], fontSize: 12)),
                      Row(
                        children: [
                          Icon(Icons.face, size: 16, color: _primary),
                          const SizedBox(width: 6),
                          Text("Use Face ID", style: GoogleFonts.inter(fontWeight: FontWeight.bold, color: _primary, fontSize: 12)),
                        ],
                      ),
                    ],
                  ).animate().fadeIn(delay: 400.ms),

                  const Spacer(),

                  // --- LOGIN BUTTON ---
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _handleLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _primary,
                        foregroundColor: Colors.white,
                        elevation: 5,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      child: _isLoading 
                        ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                        : Text("Authenticate", style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ).animate(delay: 600.ms).slideY(begin: 1.0),

                  const SizedBox(height: 20),
                  
                  // System Status
                  Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(color: _success.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(width: 6, height: 6, decoration: BoxDecoration(color: _success, shape: BoxShape.circle)),
                          const SizedBox(width: 8),
                          Text("System Operational v2.0", style: GoogleFonts.inter(fontSize: 10, color: _success, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ).animate(delay: 800.ms).fadeIn(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Updated to accept controller
  Widget _buildTextField(String label, IconData icon, bool isPassword, TextEditingController controller) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: TextField(
        controller: controller, // <--- Connected here
        obscureText: isPassword ? _isObscure : false,
        decoration: InputDecoration(
          hintText: label,
          hintStyle: GoogleFonts.inter(color: Colors.grey[400]),
          prefixIcon: Icon(icon, color: Colors.grey[400], size: 20),
          suffixIcon: isPassword 
            ? IconButton(
                icon: Icon(_isObscure ? Icons.visibility_off : Icons.visibility, color: Colors.grey[400], size: 20),
                onPressed: () => setState(() => _isObscure = !_isObscure),
              )
            : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
      ),
    ).animate().fadeIn().slideX(begin: 0.2); 
  }
}