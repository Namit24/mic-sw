import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class DowntimeScreen extends StatefulWidget {
  const DowntimeScreen({super.key});

  @override
  State<DowntimeScreen> createState() => _DowntimeScreenState();
}

class _DowntimeScreenState extends State<DowntimeScreen> {
  // Theme Colors
  final bgLight = const Color(0xFFF2F0E9);
  final primary = const Color(0xFF2D2A26);
  final danger = const Color(0xFFB91C1C);
  final warning = const Color(0xFFB45309);
  final info = const Color(0xFF0284C7); // Blue for Operational stuff

  int _selectedShift = 0; // 0 = Morning, 1 = Afternoon, 2 = Night

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgLight,
      appBar: AppBar(
        backgroundColor: bgLight,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.arrow_back, color: Color(0xFF2D2A26)),
          ),
          onPressed: () => Navigator.pop(context),
        ).animate().scale(delay: 100.ms),
        title: Text("Downtime Analysis", style: GoogleFonts.inter(color: primary, fontWeight: FontWeight.bold, fontSize: 18)),
        actions: [
          IconButton(
            icon: Icon(Icons.download_rounded, color: primary),
            onPressed: () {},
          )
        ],
      ),

      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. SHIFT SELECTOR ---
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
              child: Row(
                children: [
                  _buildShiftTab("Morning", 0),
                  _buildShiftTab("Afternoon", 1),
                  _buildShiftTab("Night", 2),
                ],
              ),
            ).animate().fadeIn().slideY(begin: -0.2),

            const SizedBox(height: 24),

            // --- 2. KPI HEADER (Total Downtime) ---
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [danger, danger.withOpacity(0.8)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: danger.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Total Downtime", style: GoogleFonts.inter(color: Colors.white70, fontWeight: FontWeight.bold, fontSize: 14)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(4)),
                        child: Text("+12% vs Avg", style: GoogleFonts.inter(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                      )
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text("45 min", style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 42)),
                  Text("Estimated Cost: \$1,250", style: GoogleFonts.inter(color: Colors.white54, fontSize: 12)),
                ],
              ),
            ).animate(delay: 200.ms).scale(),

            const SizedBox(height: 24),

            // --- 3. ROOT CAUSE BREAKDOWN ---
            Text("Root Cause Analysis", style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: primary)),
            const SizedBox(height: 16),
            Column(
              children: [
                _buildBreakdownBar("Mechanical Failure", "25 min", 0.65, danger),
                _buildBreakdownBar("Sensor Calibration", "12 min", 0.35, warning),
                _buildBreakdownBar("Material Jam", "8 min", 0.2, info),
              ].animate(interval: 100.ms).slideX(begin: 0.2).fadeIn(),
            ),

            const SizedBox(height: 24),

            // --- 4. INCIDENT LOG ---
            Text("Incident Log", style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: primary)),
            const SizedBox(height: 16),
            ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildLogCard("10:45 AM", "15m", "Hydraulic Leak", "CNC Unit A", danger),
                _buildLogCard("09:15 AM", "8m", "Emergency Stop", "Packaging Line", warning),
                _buildLogCard("08:30 AM", "22m", "Motor Overheat", "Assembly Arm", danger),
              ].animate(interval: 150.ms).slideY(begin: 0.1).fadeIn(),
            ),

             const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  // --- WIDGETS ---

  Widget _buildShiftTab(String label, int index) {
    final isSelected = _selectedShift == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedShift = index),
        child: AnimatedContainer(
          duration: 200.ms,
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? primary : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.center,
          child: Text(
            label, 
            style: GoogleFonts.inter(
              fontWeight: FontWeight.bold, 
              fontSize: 12, 
              color: isSelected ? Colors.white : Colors.grey[600]
            )
          ),
        ),
      ),
    );
  }

  Widget _buildBreakdownBar(String label, String time, double pct, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 13, color: primary)),
              Text(time, style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 13, color: primary)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              minHeight: 6,
              value: pct,
              backgroundColor: Colors.grey[100],
              valueColor: AlwaysStoppedAnimation(color),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildLogCard(String time, String duration, String reason, String machine, Color accent) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border(left: BorderSide(color: accent, width: 4)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.01), blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(time, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[500], fontWeight: FontWeight.bold)),
              const SizedBox(height: 2),
              Text(duration, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w800, color: accent)),
            ],
          ),
          Container(height: 30, width: 1, color: Colors.grey[200], margin: const EdgeInsets.symmetric(horizontal: 16)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(reason, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold, color: primary)),
                Text(machine, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[600])),
              ],
            ),
          ),
          IconButton(icon: const Icon(Icons.chevron_right, color: Colors.grey), onPressed: () {})
        ],
      ),
    );
  }
}