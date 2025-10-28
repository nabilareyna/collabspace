import 'package:collab_space/data/models/project.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WFeaturedProjectCard extends StatelessWidget {
  final Project project;
  const WFeaturedProjectCard({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    final colors = project.gradientColors;
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 12, offset: Offset(0, 6))],
      ),
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Featured Project', style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w700)),
                    SizedBox(height: 6),
                    Text('${project.name} - ${project.progress}% Complete', style: GoogleFonts.poppins(color: Colors.white.withOpacity(0.9))),
                  ],
                ),
              ),
              Icon(Icons.flash_on, color: Colors.yellow.shade300, size: 26),
            ],
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                flex: 9,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Progress', style: GoogleFonts.poppins(color: Colors.white.withOpacity(0.9), fontSize: 13)),
                        Text('${project.progress}%', style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w700)),
                      ],
                    ),
                    SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        minHeight: 8,
                        value: project.progress / 100.0,
                        backgroundColor: Colors.white.withOpacity(0.18),
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
