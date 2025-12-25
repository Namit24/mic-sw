import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class MaintenanceScreen extends StatefulWidget {
  const MaintenanceScreen({super.key});

  @override
  State<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends State<MaintenanceScreen> {
  // Theme Colors
  final bgLight = const Color(0xFFF2F0E9);
  final primary = const Color(0xFF2D2A26);
  final success = const Color(0xFF15803D);
  final warning = const Color(0xFFB45309);
  final danger = const Color(0xFFB91C1C);

  // Scroll Controller for the Date Slider
  final ScrollController _dateScrollController = ScrollController();

  // State
  int _selectedDayIndex = 0; // Start with "Today" selected
  int _selectedFilterIndex = 0;

  // Generate next 14 days dynamically
  late List<DateTime> _dates;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _dates = List.generate(14, (index) => now.add(Duration(days: index)));
  }

  // Helper to scroll the slider to the selected index
  void _scrollToIndex(int index) {
    // 60 is item width, 12 is separator width. 
    // We try to center it: (Index * itemSize) - (ScreenHalfWidth) + (ItemHalfWidth)
    double offset = (index * 72.0) - (MediaQuery.of(context).size.width / 2) + 36;
    if (offset < 0) offset = 0;
    
    _dateScrollController.animateTo(
      offset,
      duration: 300.ms,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Helper for Day Names (Replaces 'intl' package)
    final List<String> weekDays = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];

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
        title: Text("Maintenance Schedule", style: GoogleFonts.inter(color: primary, fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
        actions: [
          IconButton(icon: Icon(Icons.calendar_today, color: primary, size: 20), onPressed: () {})
        ],
      ),
      
      body: Column(
        children: [
          // --- 1. SMOOTH DATE SLIDER ---
          Container(
            height: 110,
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: ListView.separated(
              controller: _dateScrollController,
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _dates.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final date = _dates[index];
                final isSelected = index == _selectedDayIndex;
                
                // Formatting "Mon", "24" manually
                final dayName = weekDays[date.weekday - 1]; 
                final dayNum = date.day.toString();

                return GestureDetector(
                  onTap: () {
                    setState(() => _selectedDayIndex = index);
                    _scrollToIndex(index);
                  },
                  child: AnimatedContainer(
                    duration: 250.ms,
                    width: 60,
                    decoration: BoxDecoration(
                      color: isSelected ? primary : Colors.white,
                      borderRadius: BorderRadius.circular(30), // Pill shape
                      border: Border.all(color: isSelected ? primary : Colors.transparent),
                      boxShadow: isSelected 
                        ? [BoxShadow(color: primary.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))] 
                        : [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4, offset: const Offset(0, 2))],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(dayName, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: isSelected ? Colors.white54 : Colors.grey)),
                        const SizedBox(height: 4),
                        Text(dayNum, style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold, color: isSelected ? Colors.white : primary)),
                        
                        // Indicator dot for "Today" or tasks
                        if (index == 0 || index == 3) 
                          Container(
                            margin: const EdgeInsets.only(top: 8), 
                            width: 4, height: 4, 
                            decoration: BoxDecoration(color: isSelected ? Colors.white : Colors.orange, shape: BoxShape.circle)
                          )
                        else 
                          const SizedBox(height: 12) // Placeholder to keep alignment
                      ],
                    ),
                  ),
                );
              },
            ),
          ).animate().fadeIn().slideY(begin: -0.2),

          // --- 2. FILTER CHIPS ---
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _buildFilterChip("All Tasks", 0),
                const SizedBox(width: 10),
                _buildFilterChip("My Assigned", 1),
                const SizedBox(width: 10),
                _buildFilterChip("Critical", 2),
                const SizedBox(width: 10),
                _buildFilterChip("Completed", 3),
              ],
            ),
          ).animate(delay: 200.ms).fadeIn(),

          const SizedBox(height: 20),

          // --- 3. TASK LIST ---
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              physics: const BouncingScrollPhysics(),
              children: [
                _buildSectionHeader("Today's Priority"),
                _buildTaskCard(
                  "Hydraulic Pump Leak", 
                  "CNC Milling Unit A", 
                  "Urgent • 45m est", 
                  danger, 
                  ["https://i.pravatar.cc/150?img=11", "https://i.pravatar.cc/150?img=33"]
                ),
                _buildTaskCard(
                  "Overheating Sensor", 
                  "Assembly Arm B2", 
                  "Review • 20m est", 
                  warning, 
                  ["https://i.pravatar.cc/150?img=12"]
                ),

                const SizedBox(height: 24),
                _buildSectionHeader("Upcoming"),
                _buildTaskCard(
                  "Monthly Calibration", 
                  "Welding Station", 
                  "Routine • 2h est", 
                  Colors.blue, 
                  []
                ),
                 _buildTaskCard(
                  "Conveyor Belt Check", 
                  "Packaging Line 1", 
                  "Routine • 30m est", 
                  Colors.blue, 
                  ["https://i.pravatar.cc/150?img=5"]
                ),
                const SizedBox(height: 80),
              ].animate(interval: 100.ms).slideY(begin: 0.1).fadeIn(),
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: primary,
        icon: const Icon(Icons.add_task, color: Colors.white),
        label: Text("New Ticket", style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.bold)),
      ).animate(delay: 500.ms).slideY(begin: 1),
    );
  }

  // --- WIDGETS ---

  Widget _buildFilterChip(String label, int index) {
    final isSelected = _selectedFilterIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedFilterIndex = index),
      child: AnimatedContainer(
        duration: 200.ms,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? primary : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? primary : Colors.grey.shade400),
        ),
        child: Text(label, style: GoogleFonts.inter(color: isSelected ? Colors.white : Colors.grey[600], fontWeight: FontWeight.w600, fontSize: 12)),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(title, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey[500])),
    );
  }

  Widget _buildTaskCard(String title, String machine, String meta, Color priorityColor, List<String> avatars) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border(left: BorderSide(color: priorityColor, width: 4), top: BorderSide(color: Colors.grey.shade200), right: BorderSide(color: Colors.grey.shade200), bottom: BorderSide(color: Colors.grey.shade200)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(color: priorityColor.withOpacity(0.1), borderRadius: BorderRadius.circular(4)),
                child: Text(meta.toUpperCase(), style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.bold, color: priorityColor)),
              ),
              const Icon(Icons.more_horiz, color: Colors.grey),
            ],
          ),
          const SizedBox(height: 8),
          Text(title, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: const Color(0xFF2D2A26))),
          Text(machine, style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[600])),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.schedule, size: 14, color: Colors.grey),
              const SizedBox(width: 4),
              Text("Today, 2:00 PM", style: GoogleFonts.inter(fontSize: 12, color: Colors.grey)),
              const Spacer(),
              // Avatar Stack
              SizedBox(
                height: 24,
                width: 60,
                child: Stack(
                  children: [
                    for (int i = 0; i < avatars.length; i++)
                      Positioned(
                        left: i * 16.0,
                        child: CircleAvatar(
                          radius: 12,
                          backgroundColor: Colors.white,
                          backgroundImage: NetworkImage(avatars[i]),
                        ),
                      ),
                    if (avatars.isEmpty)
                       Text("Unassigned", style: GoogleFonts.inter(fontSize: 10, color: Colors.grey[400], fontStyle: FontStyle.italic)),
                  ],
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}