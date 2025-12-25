import 'dart:ui'; // Required for ImageFilter (Glassmorphism)
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

// --- IMPORTS ---
import 'machine_detail_screen.dart';
import 'maintenance_screen.dart';
import 'inventory_screen.dart';
import 'downtime_screen.dart';
import 'analytics_screen.dart';
import 'settings_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // --- 1. THEME COLORS ---
    const bgLight = Color(0xFFF2F0E9);
    const primary = Color(0xFF2D2A26);
    const success = Color(0xFF15803D);
    const warning = Color(0xFFB45309);
    const danger = Color(0xFFB91C1C);

    TextStyle headerStyle = GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: primary);

    // --- 2. DATA ---
    final List<Widget> modules = [
      _buildModuleCard(context, "Maintenance", "3 Pending", Icons.build_circle_outlined, Colors.blueGrey),
      _buildModuleCard(context, "Downtime", "45m Today", Icons.timer_off_outlined, danger),
      _buildModuleCard(context, "Inventory", "Low Stock: 2", Icons.inventory_2_outlined, warning),
      _buildModuleCard(context, "Analytics", "View Report", Icons.analytics_outlined, success),
    ];

    final List<Widget> machines = [
      _buildMachineRow(context, "CNC Milling Unit A", "Running", "Job #4092", success),
      const SizedBox(height: 10),
      _buildMachineRow(context, "Assembly Arm B2", "Warning", "Overheating", warning),
      const SizedBox(height: 10),
      _buildMachineRow(context, "Packaging Line 1", "Stopped", "Material Jam", danger),
      const SizedBox(height: 10),
      _buildMachineRow(context, "Welding Station", "Running", "Job #4100", success),
    ];

    return Scaffold(
      backgroundColor: bgLight,
      // We use a Stack to manually position the floating dock over the scroll view
      body: Stack(
        children: [
          // --- LAYER 1: SCROLLABLE CONTENT ---
          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // A. APP BAR
              SliverAppBar(
                expandedHeight: 80,
                floating: true,
                pinned: true,
                backgroundColor: bgLight.withOpacity(0.95),
                surfaceTintColor: Colors.transparent,
                flexibleSpace: FlexibleSpaceBar(
                  titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
                  title: Row(
                    children: [
                       Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: primary.withOpacity(0.2))),
                        child: const CircleAvatar(radius: 14, backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=11')),
                      ),
                      const SizedBox(width: 10),
                      Text("Factory Overview", style: GoogleFonts.inter(color: primary, fontWeight: FontWeight.bold, fontSize: 16)),
                    ],
                  ),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.notifications_none_rounded, size: 28),
                    onPressed: () {},
                  ).animate(onPlay: (c) => c.repeat(reverse: true)).shake(delay: 2.seconds, hz: 4) 
                ],
              ),

              SliverPadding(
                padding: const EdgeInsets.all(20),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // B. AI INSIGHTS
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [primary, primary.withOpacity(0.9)]),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [BoxShadow(color: primary.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4))],
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                            child: const Icon(Icons.auto_awesome, color: Colors.white, size: 24),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("AI Insight", style: GoogleFonts.inter(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                                const SizedBox(height: 4),
                                Text("Predicted maintenance for CNC-04 in 48h.", style: GoogleFonts.inter(color: Colors.white, fontSize: 13, height: 1.4)),
                              ],
                            ),
                          ),
                          const Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 14),
                        ],
                      ),
                    ).animate().fadeIn().slideY(begin: 0.2),

                    const SizedBox(height: 24),

                    // C. KEY METRICS
                    Row(
                      children: [
                        _buildBigMetricCard("Availability", "94%", 0.94, success, Icons.access_time_filled),
                        const SizedBox(width: 12),
                        _buildBigMetricCard("Performance", "82%", 0.82, warning, Icons.speed),
                      ],
                    ).animate(delay: 100.ms).fadeIn(),
                    
                    const SizedBox(height: 24),

                    // D. MODULE GRID
                    Text("Modules", style: headerStyle),
                    const SizedBox(height: 12),
                    GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2, 
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.6,
                      children: modules.animate(interval: 100.ms).fadeIn().scale(begin: const Offset(0.9, 0.9)), 
                    ),

                    const SizedBox(height: 24),

                    // E. MACHINE STATUS
                    Text("Machine Status", style: headerStyle),
                    const SizedBox(height: 12),
                    Column(
                      children: machines.animate(interval: 100.ms).slideX(begin: 0.2).fadeIn(),
                    ),

                    // EXTRA PADDING AT BOTTOM so content isn't hidden by the floating navbar
                    const SizedBox(height: 140), 
                  ]),
                ),
              ),
            ],
          ),

          // --- LAYER 2: THE FLOATING DOCK (Absolute Positioning) ---
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: Stack(
              clipBehavior: Clip.none, // Allow button to overflow the top
              alignment: Alignment.center,
              children: [
                // 1. The Glass Bar
                ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10), // Glass effect
                    child: Container(
                      height: 70,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9), // Semi-transparent white
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: Colors.white.withOpacity(0.2)),
                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10)),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Left Icons
                          Row(
                            children: [
                              _buildNavItem(Icons.dashboard_rounded, "Overview", true, primary),
                              const SizedBox(width: 24),
                              _buildNavItem(Icons.precision_manufacturing_rounded, "Machines", false, primary),
                            ],
                          ),
                          // Right Icons
                          Row(
                            children: [
                              _buildNavItem(Icons.build_circle_outlined, "Maint.", false, primary),
                              const SizedBox(width: 24),
                              GestureDetector(
                                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsScreen())),
                                child: _buildNavItem(Icons.settings_outlined, "Settings", false, primary),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // 2. The Floating Action Button (Popped Up)
                Positioned(
                  top: -25, // Moves it UP out of the bar
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: primary,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(color: primary.withOpacity(0.4), blurRadius: 15, offset: const Offset(0, 8)),
                        ],
                        border: Border.all(color: bgLight, width: 4), // Border matches bg to look "cut out"
                      ),
                      child: const Icon(Icons.add, color: Colors.white, size: 32),
                    ),
                  ).animate(delay: 500.ms).scale(curve: Curves.elasticOut),
                ),
              ],
            ).animate(delay: 400.ms).slideY(begin: 1.0, curve: Curves.easeOutQuart),
          ),
        ],
      ),
    );
  }

  // --- HELPERS ---

  Widget _buildNavItem(IconData icon, String label, bool isActive, Color color) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: isActive ? color : Colors.grey[400], size: 26)
            .animate(target: isActive ? 1 : 0).scale(begin: const Offset(1, 1), end: const Offset(1.1, 1.1)),
        if (isActive) 
          Container(margin: const EdgeInsets.only(top: 4), width: 4, height: 4, decoration: BoxDecoration(color: color, shape: BoxShape.circle))
      ],
    );
  }

  Widget _buildBigMetricCard(String title, String value, double percent, Color color, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 5)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon, size: 20, color: Colors.grey[400]),
                Text(title.toUpperCase(), style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 10),
            Text(value, style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.bold, color: const Color(0xFF2D2A26))),
            const SizedBox(height: 8),
            Stack(
              children: [
                Container(height: 6, decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(10))),
                FractionallySizedBox(
                  widthFactor: percent,
                  child: Container(height: 6, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10))),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildModuleCard(BuildContext context, String title, String subtitle, IconData icon, Color accent) {
    return GestureDetector(
      onTap: () {
        if (title == "Maintenance") {
           Navigator.push(context, MaterialPageRoute(builder: (context) => const MaintenanceScreen()));
        }
        else if (title == "Inventory") {
           Navigator.push(context, MaterialPageRoute(builder: (context) => const InventoryScreen()));
        }
        else if (title == "Downtime") {
           Navigator.push(context, MaterialPageRoute(builder: (context) => const DowntimeScreen()));
        }
        else if (title == "Analytics") {
           Navigator.push(context, MaterialPageRoute(builder: (context) => const AnalyticsScreen()));
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.01), blurRadius: 4, offset: const Offset(0, 2))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: accent.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
              child: Icon(icon, color: accent, size: 24),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 15, color: const Color(0xFF2D2A26))),
                Text(subtitle, style: GoogleFonts.inter(fontSize: 11, color: Colors.grey[500])),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildMachineRow(BuildContext context, String name, String status, String detail, Color statusColor) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MachineDetailScreen(
              machineName: name,
              status: status,
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.01), blurRadius: 4, offset: const Offset(0, 2))],
        ),
        child: Row(
          children: [
            Container(
              width: 4, height: 40,
              decoration: BoxDecoration(color: statusColor, borderRadius: BorderRadius.circular(4)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 14)),
                  Text(detail, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[500])),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
              child: Text(status, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.bold, color: statusColor)),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right, color: Colors.grey, size: 18),
          ],
        ),
      ),
    );
  }
}