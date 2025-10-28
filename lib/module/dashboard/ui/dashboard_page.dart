import 'package:collab_space/components/w_featured_project_card.dart';
import 'package:collab_space/components/w_stat_card.dart';
import 'package:collab_space/module/dashboard/controller/c_dashboard_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardPage extends GetView<CDashboardPage> {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final horizontal = 16.0;
    final projects = [
      {
        'name': 'Website Redesign',
        'desc': 'Modernize company website',
        'progress': 65,
        'color': [Color(0xFF5B63F5), Color(0xFFA78BFA)],
        'icon': '🎨',
      },
      {
        'name': 'Mobile App',
        'desc': 'Build iOS & Android app',
        'progress': 40,
        'color': [Color(0xFF06B6D4), Color(0xFF22D3EE)],
        'icon': '📱',
      },
      {
        'name': 'API Integration',
        'desc': 'Connect third-party APIs',
        'progress': 85,
        'color': [Color(0xFF10B981), Color(0xFF34D399)],
        'icon': '⚙️',
      },
    ];
    return Scaffold(
      // background gradient like React: from-neutral-50 to white
      body: SafeArea(
        child: Column(
          children: [
            // Header (gradient)
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF5B63F5), Color(0xFF7B89FF), Color(0xFFA78BFA)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 8, offset: Offset(0, 3))],
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: horizontal, vertical: 18),
                child: Column(
                  children: [
                    // top row: title + avatar
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Dashboard', style: GoogleFonts.poppins(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                            SizedBox(height: 4),
                            Text('Welcome back, Alex', style: GoogleFonts.poppins(color: Colors.white.withOpacity(0.85), fontSize: 13)),
                          ],
                        ),
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(color: Colors.white.withOpacity(0.22)),
                          ),
                          child: Center(child: Text('👤', style: GoogleFonts.poppins(fontSize: 18))),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    // Search bar
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            style: TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              prefixIcon: Icon(Icons.search, color: Colors.white.withOpacity(0.7), size: 20),
                              hintText: 'Search projects...',
                              hintStyle: TextStyle(color: Colors.white.withOpacity(0.65)),
                              filled: true,
                              fillColor: Colors.white.withOpacity(0.08),
                              contentPadding: EdgeInsets.symmetric(vertical: 12),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: Colors.white.withOpacity(0.18)),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: Colors.white.withOpacity(0.18)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: Colors.white.withOpacity(0.32), width: 1.5),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Body content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: horizontal, vertical: 16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: WStatCard(
                            gradient: LinearGradient(colors: [Color(0xFFEFEFFF), Color(0xFFDDE9FF)]),
                            icon: Icons.check_circle,
                            iconBgGradient: LinearGradient(colors: [Color(0xFF5B63F5), Color(0xFF7B89FF)]),
                            label: 'Active Tasks',
                            value: '12',
                            valueColor: Color(0xFF5B63F5),
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: WStatCard(
                            gradient: LinearGradient(colors: [Color(0xFFE8FBFD), Color(0xFFEFF9FF)]),
                            icon: Icons.trending_up,
                            iconBgGradient: LinearGradient(colors: [Color(0xFF06B6D4), Color(0xFF22D3EE)]),
                            label: 'Projects',
                            value: '12',
                            valueColor: Color(0xFF06B6D4),
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: WStatCard(
                            gradient: LinearGradient(colors: [Color(0xFFEFFCF6), Color(0xFFEFFAF3)]),
                            icon: Icons.group,
                            iconBgGradient: LinearGradient(colors: [Color(0xFF10B981), Color(0xFF34D399)]),
                            label: 'Team Members',
                            value: '8',
                            valueColor: Color(0xFF10B981),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),

                    // Featured Project
                    Obx(() {
                      final featured = controller.projects.isNotEmpty ? controller.projects.first : null;
                      if (featured == null) return SizedBox.shrink();
                      return WFeaturedProjectCard(project: featured);
                    }),

                    SizedBox(height: 18),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Your Projects', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
                        TextButton.icon(
                          onPressed: () {},
                          icon: Icon(Icons.add, color: Color(0xFF5B63F5), size: 18),
                          label: Text('Add', style: GoogleFonts.poppins(color: Color(0xFF5B63F5), fontWeight: FontWeight.w600)),
                        ),
                      ],
                    ),

                    SizedBox(height: 8),

                    ...projects.map(
                      (p) => _buildProjectCard(
                        name: p['name'] as String,
                        desc: p['desc'] as String,
                        progress: p['progress'] as int,
                        colors: p['color'] as List<Color>,
                        icon: p['icon'] as String,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.task), label: "Task"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
        currentIndex: controller.pageIndex.value,
        showSelectedLabels: true,
        selectedItemColor: Color(0XFFF524C57),
        onTap: (int i) => controller.changePage(i),
      ),
    );
  }
}

Widget _buildProjectCard({required String name, required String desc, required int progress, required List<Color> colors, required String icon}) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6)],
    ),
    child: Column(
      children: [
        Row(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(gradient: LinearGradient(colors: colors), borderRadius: BorderRadius.circular(12)),
              child: Center(child: Text(icon, style: GoogleFonts.poppins(fontSize: 22))),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(desc, style: GoogleFonts.poppins(color: Colors.grey.shade600, fontSize: 12)),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: progress / 100,
                      backgroundColor: Colors.grey.shade200,
                      valueColor: AlwaysStoppedAnimation<Color>(colors.first),
                      minHeight: 6,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text("$progress%", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
          ],
        ),
        SizedBox(height: 10),
        Divider(height: 1, color: Colors.grey.shade100),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildAvatarRow(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(999), border: Border.all(color: Colors.grey.shade300)),
              child: Text("18 tasks", style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.black87)),
            ),
          ],
        ),
      ],
    ),
  );
}

Widget _buildAvatarRow() {
  final avatars = [_buildAvatar("A", const Color(0xFF5B63F5)), _buildAvatar("B", const Color(0xFFA78BFA)), _buildAvatar("C", const Color(0xFF06B6D4))];

  return SizedBox(
    width: 120,
    height: 32,
    child: Stack(
      clipBehavior: Clip.none,
      children: [
        for (int i = 0; i < avatars.length; i++)
          Positioned(
            left: i * 24, // jarak antar avatar
            child: avatars[i],
          ),
        Positioned(
          left: avatars.length * 24,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(999)),
            child: const Text("+2", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.black54)),
          ),
        ),
      ],
    ),
  );
}

Widget _buildAvatar(String label, Color color) {
  return CircleAvatar(radius: 16, backgroundColor: color, child: Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)));
}
