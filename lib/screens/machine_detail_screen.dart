import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class MachineDetailScreen extends StatelessWidget {
  final String machineName;
  final String status;
  
  const MachineDetailScreen({
    super.key, 
    this.machineName = "CNC Milling Unit A", 
    this.status = "Running"
  });

  @override
  Widget build(BuildContext context) {
    // Colors
    const bgLight = Color(0xFFF2F0E9);
    const primary = Color(0xFF2D2A26);
    const success = Color(0xFF15803D);
    const warning = Color(0xFFB45309);
    
    // Status Color Logic
    final Color statusColor = status == "Running" ? success : warning;

    return Scaffold(
      backgroundColor: bgLight,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // --- 1. EXPANDED APP BAR WITH LOCAL ASSET IMAGE ---
          SliverAppBar(
            expandedHeight: 240,
            pinned: true,
            backgroundColor: bgLight,
            leading: IconButton(
              icon: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.arrow_back, color: primary),
              ),
              onPressed: () => Navigator.pop(context),
            ).animate().scale(delay: 200.ms),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // FIXED: Loads from assets/images/machine_header.jpg
                  Image.asset(
                    "assets/images/machine_header (1).jpg",
                    fit: BoxFit.cover,
                    color: Colors.black.withOpacity(0.3), // Darken for text readability
                    colorBlendMode: BlendMode.darken,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: const Color(0xFF2D2A26),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.broken_image, color: Colors.white54, size: 40),
                            const SizedBox(height: 8),
                            Text(
                              "Image not found",
                              style: GoogleFonts.inter(color: Colors.white54, fontSize: 12),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  
                  // Text & Status Overlay
                  Positioned(
                    bottom: 20, left: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(color: statusColor, borderRadius: BorderRadius.circular(20)),
                          child: Row(
                            children: [
                              Animate(
                                onPlay: (controller) => controller.repeat(reverse: true),
                                effects: [FadeEffect(duration: 1.seconds)],
                                child: const Icon(Icons.circle, size: 8, color: Colors.white),
                              ),
                              const SizedBox(width: 6),
                              Text(status.toUpperCase(), style: GoogleFonts.inter(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(machineName, style: GoogleFonts.inter(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                      ],
                    ).animate().slideY(begin: 0.3).fadeIn(),
                  )
                ],
              ),
            ),
          ),

          // --- 2. MAIN CONTENT ---
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    
                    // --- A. REAL-TIME SENSORS ---
                    Text("Live Sensors", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold, color: primary)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _buildSensorCard("Temp", "62°C", Icons.thermostat, Colors.orangeAccent),
                        const SizedBox(width: 12),
                        _buildSensorCard("Vibration", "1.2mm", Icons.vibration, Colors.purpleAccent),
                        const SizedBox(width: 12),
                        _buildSensorCard("Speed", "1200", Icons.speed, Colors.blueAccent),
                      ].animate(interval: 100.ms).fadeIn().slideX(begin: 0.2),
                    ),

                    const SizedBox(height: 24),

                    // --- B. EFFICIENCY GRAPH ---
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Efficiency Trend", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold, color: primary)),
                        Text("Last 1 hr", style: GoogleFonts.inter(fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      height: 180,
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: primary, 
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(color: primary.withOpacity(0.3), blurRadius: 10)],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("98.5%", style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
                          Text("Current Efficiency", style: GoogleFonts.inter(fontSize: 12, color: Colors.white54)),
                          const Spacer(),
                          // Custom Chart Widget
                          SizedBox(
                            height: 60,
                            width: double.infinity,
                            child: CustomPaint(painter: ChartPainter(color: success)),
                          ),
                        ],
                      ),
                    ).animate().fadeIn().scale(begin: const Offset(0.95, 0.95)),

                    const SizedBox(height: 24),

                    // --- C. MAINTENANCE LOGS ---
                    Text("Recent Activity", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold, color: primary)),
                    const SizedBox(height: 12),
                    ListView(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        _buildLogItem("Preventive Maintenance", "Checked coolant levels", "2h ago", Icons.build_circle),
                        _buildLogItem("System Alert", "Vibration anomaly detected", "5h ago", Icons.warning_amber, isAlert: true),
                        _buildLogItem("Shift Change", "Operator ID: #8821 logged in", "8h ago", Icons.badge),
                      ].animate(interval: 100.ms).fadeIn().slideY(begin: 0.1),
                    ),
                    
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
      
      // Control Panel
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Colors.grey.shade200))),
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.stop_circle_outlined, color: Colors.red),
                label: const Text("Emergency Stop"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade50,
                  foregroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  elevation: 0,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.settings, color: Colors.white),
                label: const Text("Calibrate"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  elevation: 0,
                ),
              ),
            ),
          ],
        ),
      ).animate(delay: 500.ms).slideY(begin: 1),
    );
  }

  // --- WIDGETS ---

  Widget _buildSensorCard(String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(value, style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(label, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildLogItem(String title, String sub, String time, IconData icon, {bool isAlert = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        // FIXED: Using correct border logic (no duplicate keys)
        border: isAlert 
          ? Border(
              top: BorderSide(color: Colors.grey.shade200),
              right: BorderSide(color: Colors.grey.shade200),
              bottom: BorderSide(color: Colors.grey.shade200),
              left: const BorderSide(color: Colors.orange, width: 4),
            )
          : Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: Colors.grey[700], size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 14)),
                Text(sub, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[600])),
              ],
            ),
          ),
          Text(time, style: GoogleFonts.inter(fontSize: 11, color: Colors.grey[400])),
        ],
      ),
    );
  }
}

// --- CUSTOM PAINTER FOR GRAPH ---
class ChartPainter extends CustomPainter {
  final Color color;
  ChartPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    path.moveTo(0, size.height * 0.7);
    path.quadraticBezierTo(size.width * 0.1, size.height * 0.4, size.width * 0.2, size.height * 0.6);
    path.quadraticBezierTo(size.width * 0.3, size.height * 0.8, size.width * 0.4, size.height * 0.5);
    path.quadraticBezierTo(size.width * 0.5, size.height * 0.3, size.width * 0.6, size.height * 0.6);
    path.quadraticBezierTo(size.width * 0.7, size.height * 0.9, size.width * 0.8, size.height * 0.4);
    path.quadraticBezierTo(size.width * 0.9, size.height * 0.2, size.width, size.height * 0.5);

    final shadowPaint = Paint()
      ..style = PaintingStyle.fill
      ..shader = LinearGradient(
        colors: [color.withOpacity(0.3), color.withOpacity(0.0)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final shadowPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(shadowPath, shadowPaint);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}