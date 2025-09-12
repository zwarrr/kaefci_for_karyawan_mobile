import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PresensiCard extends StatelessWidget {
  final bool isInsideLocation;
  final double scale;

  const PresensiCard({required this.isInsideLocation, required this.scale, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24 * scale, vertical: 8 * scale),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12 * scale, vertical: 10 * scale),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12 * scale),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(.12), blurRadius: 12 * scale, offset: Offset(0, 6 * scale)),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Presensi masuk', style: GoogleFonts.poppins(fontSize: 13 * scale, fontWeight: FontWeight.w600, color: Colors.black87)),
                  SizedBox(height: 4 * scale),
                  Text(isInsideLocation ? 'Anda berada di area lokasi' : 'Lokasi tidak terdeteksi', style: GoogleFonts.poppins(fontSize: 12 * scale, color: isInsideLocation ? Colors.blue : Colors.red)),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(8 * scale),
              decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(8 * scale)),
              child: Icon(Icons.map, color: Colors.blue, size: 18 * scale),
            ),
          ],
        ),
      ),
    );
  }
}
