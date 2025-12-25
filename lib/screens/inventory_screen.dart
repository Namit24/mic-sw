import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  // Theme Colors
  final bgLight = const Color(0xFFF2F0E9);
  final primary = const Color(0xFF2D2A26);
  final warning = const Color(0xFFB45309);
  final danger = const Color(0xFFB91C1C);
  final success = const Color(0xFF15803D);

  int _selectedCategoryIndex = 0;
  final List<String> _categories = ["All Items", "Spare Parts", "Raw Material", "Safety Gear"];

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
        title: Text("Inventory", style: GoogleFonts.inter(color: primary, fontWeight: FontWeight.bold, fontSize: 18)),
        actions: [
          IconButton(icon: Icon(Icons.search, color: primary), onPressed: () {}),
          IconButton(icon: Icon(Icons.filter_list, color: primary), onPressed: () {}),
        ],
      ),
      
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. CRITICAL STOCK ALERTS (Horizontal Scroll) ---
            Text("Critical Low Stock", style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey[600])),
            const SizedBox(height: 12),
            SizedBox(
              height: 140,
              child: ListView(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                children: [
                  _buildAlertCard("Hydraulic Oil", "12 Liters left", "Reorder Now", danger, Icons.water_drop),
                  const SizedBox(width: 12),
                  _buildAlertCard("M4 Bolts", "45 Units left", "Low Stock", warning, Icons.build),
                  const SizedBox(width: 12),
                  _buildAlertCard("Safety Gloves", "8 Pairs", "Critical", danger, Icons.back_hand),
                ].animate(interval: 100.ms).slideX(begin: 0.2).fadeIn(),
              ),
            ),

            const SizedBox(height: 24),

            // --- 2. CATEGORY TABS ---
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final isSelected = _selectedCategoryIndex == index;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedCategoryIndex = index),
                    child: AnimatedContainer(
                      duration: 200.ms,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? primary : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: isSelected ? primary : Colors.grey.shade300),
                      ),
                      child: Text(
                        _categories[index], 
                        style: GoogleFonts.inter(
                          color: isSelected ? Colors.white : Colors.grey[600], 
                          fontWeight: FontWeight.w600, 
                          fontSize: 12
                        )
                      ),
                    ),
                  );
                },
              ),
            ).animate().fadeIn(),

            const SizedBox(height: 20),

            // --- 3. INVENTORY LIST ---
            Column(
              children: [
                _buildInventoryItem("CNC Drill Bit 5mm", "SKU-8821", 85, 100, success),
                _buildInventoryItem("Conveyor Belt Segment", "SKU-9940", 12, 50, warning),
                _buildInventoryItem("Coolant Fluid (L)", "SKU-3321", 5, 100, danger),
                _buildInventoryItem("Packaging Boxes", "SKU-1102", 450, 500, success),
                _buildInventoryItem("Bearing Set X2", "SKU-5543", 32, 40, success),
                _buildInventoryItem("Emergency Stop Switch", "SKU-0012", 2, 10, danger),
              ].animate(interval: 80.ms).slideY(begin: 0.1).fadeIn(),
            ),
            
            const SizedBox(height: 80),
          ],
        ),
      ),

      // Scan FAB
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: primary,
        icon: const Icon(Icons.qr_code_scanner, color: Colors.white),
        label: Text("Scan Item", style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold)),
      ).animate(delay: 500.ms).slideY(begin: 1),
    );
  }

  // --- WIDGETS ---

  Widget _buildAlertCard(String title, String sub, String badge, Color color, IconData icon) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: color.withOpacity(0.4), blurRadius: 8, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: Colors.white, size: 24),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(4)),
                child: Text(badge.toUpperCase(), style: GoogleFonts.inter(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)),
              )
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
              const SizedBox(height: 4),
              Text(sub, style: GoogleFonts.inter(color: Colors.white70, fontSize: 12)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildInventoryItem(String name, String sku, int current, int max, Color statusColor) {
    double percent = current / max;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.01), blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          // Icon Box
          Container(
            height: 48, width: 48,
            decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(10)),
            child: Icon(Icons.inventory_2_outlined, color: Colors.grey[600]),
          ),
          const SizedBox(width: 16),
          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 14, color: const Color(0xFF2D2A26))),
                Text(sku, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[500])),
                const SizedBox(height: 8),
                // Progress Bar
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: percent,
                    backgroundColor: Colors.grey[100],
                    valueColor: AlwaysStoppedAnimation(statusColor),
                    minHeight: 4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Count
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text("$current", style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF2D2A26))),
              Text("/$max", style: GoogleFonts.inter(fontSize: 10, color: Colors.grey[500])),
            ],
          )
        ],
      ),
    );
  }
}