import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WStatCard extends StatelessWidget {
  final LinearGradient gradient;
  final LinearGradient iconBgGradient;
  final IconData icon;
  final String label;
  final String value;
  final Color valueColor;
  const WStatCard({
    super.key,
    required this.gradient,
    required this.icon,
    required this.iconBgGradient,
    required this.label,
    required this.value,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black45, blurRadius: 8, offset: Offset(0, 4), spreadRadius: -6)],
      ),
      padding: EdgeInsets.symmetric(vertical: 14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(gradient: iconBgGradient, borderRadius: BorderRadius.circular(8)),
            child: Center(child: Icon(icon, color: Colors.white, size: 20)),
          ),
          SizedBox(height: 8),
          Text(value, style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: valueColor)),
          SizedBox(height: 4),
          Text(label, style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey.shade600)),
        ],
      ),
    );
  }
}
