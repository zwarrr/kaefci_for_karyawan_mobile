import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LocationIndicator extends StatelessWidget {
  final bool isInsideArea;

  const LocationIndicator({super.key, required this.isInsideArea});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      margin: EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isInsideArea ? Icons.check_circle : Icons.warning,
            color: isInsideArea ? Colors.blue : Colors.red,
          ),
          SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isInsideArea ? 'Presensi masuk' : 'Presensi gagal',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: isInsideArea ? Colors.black : Colors.red,
                ),
              ),
              Text(
                isInsideArea
                    ? 'Anda berada di area lokasi'
                    : 'Anda di luar area lokasi',
                style: GoogleFonts.poppins(fontSize: 10),
              ),
            ],
          ),
          SizedBox(width: 8),
          Icon(
            Icons.location_on,
            color: isInsideArea ? Colors.blue : Colors.red,
          ),
        ],
      ),
    );
  }
}
