import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  // Theme Colors
  final bgLight = const Color(0xFFF2F0E9);
  final primary = const Color(0xFF2D2A26);
  final success = const Color(0xFF15803D);
  final warning = const Color(0xFFB45309);
  final info = const Color(0xFF0284C7);

  int _selectedPeriod = 0; // 0=Week, 1=Month, 2=Year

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
        title: Text("Production Analytics", style: GoogleFonts.inter(color: primary, fontWeight: FontWeight.bold, fontSize: 18)),
        actions: [
          IconButton(icon: Icon(Icons.share, color: primary), onPressed: () {}),
        ],
      ),
      
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. PERIOD TOGGLE ---
            Center(
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildToggle("Week", 0),
                    _buildToggle("Month", 1),
                    _buildToggle("Year", 2),
                  ],
                ),
              ),
            ).animate().fadeIn().slideY(begin: -0.2),

            const SizedBox(height: 24),

            // --- 2. PRODUCTION TREND CHART ---
            Text("Output vs Target", style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: primary)),
            const SizedBox(height: 12),
            Container(
              height: 220,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: primary,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: primary.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildLegendItem("Actual", success),
                      _buildLegendItem("Target", Colors.white38),
                    ],
                  ),
                  const Spacer(),
                  SizedBox(
                    height: 140,
                    width: double.infinity,
                    child: CustomPaint(painter: LineChartPainter(accent: success)),
                  ),
                ],
              ),
            ).animate(delay: 200.ms).scale(),

            const SizedBox(height: 24),

            // --- 3. OEE BREAKDOWN (Donut Chart) ---
            Text("OEE Composition", style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: primary)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Row(
                children: [
                  // Donut Chart
                  SizedBox(
                    height: 120,
                    width: 120,
                    child: CustomPaint(
                      painter: DonutChartPainter(
                        slices: [0.65, 0.25, 0.1], // Availability, Performance, Quality
                        colors: [success, warning, info],
                      ),
                      child: Center(
                        child: Text("85%", style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.bold, color: primary)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),
                  // Legend
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildStatRow("Availability", "92%", success),
                        const SizedBox(height: 12),
                        _buildStatRow("Performance", "78%", warning),
                        const SizedBox(height: 12),
                        _buildStatRow("Quality", "99%", info),
                      ],
                    ),
                  )
                ],
              ),
            ).animate(delay: 300.ms).fadeIn().slideX(begin: 0.1),

            const SizedBox(height: 24),

            // --- 4. EXPORT REPORTS ---
            Text("Reports", style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: primary)),
            const SizedBox(height: 12),
            _buildReportCard("Monthly Efficiency Report", "PDF • 2.4 MB", Icons.picture_as_pdf, Colors.red),
            _buildReportCard("Downtime Log - Q3", "CSV • 850 KB", Icons.table_chart, Colors.green),
            
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  // --- WIDGETS ---

  Widget _buildToggle(String label, int index) {
    final isSelected = _selectedPeriod == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedPeriod = index),
      child: AnimatedContainer(
        duration: 200.ms,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? primary : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Text(label, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: isSelected ? Colors.white : Colors.grey)),
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(label, style: GoogleFonts.inter(color: Colors.white70, fontSize: 10)),
      ],
    );
  }

  Widget _buildStatRow(String label, String val, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(width: 4, height: 12, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
            const SizedBox(width: 8),
            Text(label, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[600], fontWeight: FontWeight.w500)),
          ],
        ),
        Text(val, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold, color: primary)),
      ],
    );
  }

  Widget _buildReportCard(String title, String meta, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 14)),
                Text(meta, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[500])),
              ],
            ),
          ),
          const Icon(Icons.download, color: Colors.grey),
        ],
      ),
    );
  }
}

// --- CUSTOM PAINTERS ---

class LineChartPainter extends CustomPainter {
  final Color accent;
  LineChartPainter({required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = accent
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final targetPaint = Paint()
      ..color = Colors.white24
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    
    // --- FIXED: Manual Dash Drawing Loop ---
    // Instead of using pathEffect which caused the error, we manually draw short lines.
    double dashWidth = 5;
    double dashSpace = 5;
    double startX = 0;
    final y = size.height * 0.3; // Target line height

    while (startX < size.width) {
      canvas.drawLine(Offset(startX, y), Offset(startX + dashWidth, y), targetPaint);
      startX += dashWidth + dashSpace;
    }

    // Draw Actual Data Line (Curved)
    final path = Path();
    path.moveTo(0, size.height * 0.8);
    path.cubicTo(size.width * 0.2, size.height * 0.9, size.width * 0.3, size.height * 0.5, size.width * 0.5, size.height * 0.6);
    path.cubicTo(size.width * 0.7, size.height * 0.7, size.width * 0.8, size.height * 0.2, size.width, size.height * 0.3);
    canvas.drawPath(path, paint);

    // Draw Gradient Fill under line
    final fillPaint = Paint()
      ..style = PaintingStyle.fill
      ..shader = LinearGradient(
        colors: [accent.withOpacity(0.3), accent.withOpacity(0.0)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final fillPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    
    canvas.drawPath(fillPath, fillPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class DonutChartPainter extends CustomPainter {
  final List<double> slices; // Proportions (0.0 to 1.0)
  final List<Color> colors;

  DonutChartPainter({required this.slices, required this.colors});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) / 2;
    final strokeWidth = 12.0;
    
    final rect = Rect.fromCircle(center: center, radius: radius - strokeWidth / 2);
    double startAngle = -pi / 2; // Start from top

    for (int i = 0; i < slices.length; i++) {
      final sweepAngle = 2 * pi * slices[i];
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round
        ..color = colors[i % colors.length];

      // Draw arc with a tiny gap between segments
      canvas.drawArc(rect, startAngle + 0.05, sweepAngle - 0.05, false, paint);
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}