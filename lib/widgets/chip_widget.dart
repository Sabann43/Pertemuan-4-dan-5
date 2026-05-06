import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ChipWidget extends StatelessWidget {
  final Color warna;
  final IconData icon;
  final String label;
  final int value;

  const ChipWidget({
    super.key,
    required this.warna,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF151921),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: warna.withOpacity(0.5),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: warna.withOpacity(0.2),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: warna),
          const SizedBox(width: 8),
          Text(
            label,
            style: GoogleFonts.orbitron(
              color: Colors.white54,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            value.toString(),
            style: GoogleFonts.russoOne(
              color: Colors.white,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}