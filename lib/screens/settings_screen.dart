import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Theme Colors
  final bgLight = const Color(0xFFF2F0E9);
  final primary = const Color(0xFF2D2A26);
  final danger = const Color(0xFFB91C1C);

  bool _notificationsEnabled = true;
  bool _darkMode = false;
  String _selectedRole = "Manager";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgLight,
      appBar: AppBar(
        backgroundColor: bgLight,
        elevation: 0,
        leading: IconButton(
          icon: const CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.arrow_back, color: Color(0xFF2D2A26)),
          ),
          onPressed: () => Navigator.pop(context),
        ).animate().scale(delay: 100.ms),
        title: Text("Settings", style: GoogleFonts.inter(color: primary, fontWeight: FontWeight.bold, fontSize: 18)),
      ),
      
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. PROFILE CARD ---
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: primary,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: primary.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
                    child: const CircleAvatar(radius: 30, backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=11')),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("James Anderson", style: GoogleFonts.inter(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text("Plant Manager • ID: #8821", style: GoogleFonts.inter(color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(20)),
                    child: Text("EDIT", style: GoogleFonts.inter(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  )
                ],
              ),
            ).animate().slideY(begin: -0.1).fadeIn(),

            const SizedBox(height: 32),

            // --- 2. ROLE SWITCHER (Simulating Role-Based Access) ---
            Text("Active Role", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey[600])),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
              child: Row(
                children: [
                  _buildRoleTab("Operator", "Limited Access"),
                  _buildRoleTab("Manager", "Full Access"),
                ],
              ),
            ).animate(delay: 100.ms).fadeIn(),

            const SizedBox(height: 32),

            // --- 3. APP SETTINGS ---
            Text("Preferences", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey[600])),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade200)),
              child: Column(
                children: [
                  _buildSwitchTile("Push Notifications", "Alerts for critical downtime", _notificationsEnabled, (v) => setState(() => _notificationsEnabled = v)),
                  Divider(height: 1, color: Colors.grey.shade100),
                  _buildSwitchTile("Dark Mode", "Adjust contrast for night shifts", _darkMode, (v) => setState(() => _darkMode = v)),
                  Divider(height: 1, color: Colors.grey.shade100),
                  _buildActionTile("Security", "Biometrics & 2FA", Icons.security),
                  Divider(height: 1, color: Colors.grey.shade100),
                  _buildActionTile("Language", "English (US)", Icons.language),
                ],
              ),
            ).animate(delay: 200.ms).slideY(begin: 0.1).fadeIn(),

            const SizedBox(height: 32),
            
            // --- 4. LOGOUT BUTTON ---
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: danger.withOpacity(0.1),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text("Log Out", style: GoogleFonts.inter(color: danger, fontWeight: FontWeight.bold)),
              ),
            ).animate(delay: 300.ms).fadeIn(),
            
            const SizedBox(height: 20),
            Center(child: Text("Version 1.0.4 (Build 220)", style: GoogleFonts.inter(color: Colors.grey[400], fontSize: 10))),
          ],
        ),
      ),
    );
  }

  // --- WIDGETS ---

  Widget _buildRoleTab(String role, String sub) {
    final isSelected = _selectedRole == role;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedRole = role),
        child: AnimatedContainer(
          duration: 200.ms,
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? primary : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              Text(role, style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 14, color: isSelected ? Colors.white : Colors.grey[600])),
              Text(sub, style: GoogleFonts.inter(fontSize: 10, color: isSelected ? Colors.white54 : Colors.grey[400])),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSwitchTile(String title, String sub, bool value, Function(bool) onChanged) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 14, color: primary)),
                Text(sub, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[500])),
              ],
            ),
          ),
          CupertinoSwitch(value: value, onChanged: onChanged, activeColor: primary),
        ],
      ),
    );
  }

  Widget _buildActionTile(String title, String sub, IconData icon) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(8)),
              child: Icon(icon, size: 18, color: primary),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 14, color: primary)),
                  if (sub.isNotEmpty) Text(sub, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[500])),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, size: 20, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}