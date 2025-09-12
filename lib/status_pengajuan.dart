import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Dipakai juga di dashboard untuk badge pending
const List<Map<String, String>> pengajuanData = [
  {
    "tanggal": "01-01-2020",
    "status": "Diizinkan",
    "jam": "12:20",
    "bukti": "https://via.placeholder.com/40x40.png?text=IMG1",
    "alasan": "Keluarga",
  },
  {
    "tanggal": "02-01-2020",
    "status": "Ditolak",
    "jam": "09:12",
    "bukti": "https://via.placeholder.com/40x40.png?text=IMG2",
    "alasan": "Lelah",
  },
  {
    "tanggal": "03-01-2020",
    "status": "Proses",
    "jam": "15:21",
    "bukti": "https://via.placeholder.com/40x40.png?text=IMG3",
    "alasan": "Sakit",
  },
];

int pendingPengajuanCount() =>
    pengajuanData
        .where((e) => (e['status'] ?? '').toLowerCase() == 'proses')
        .length;

class RiwayatPengajuanPage extends StatelessWidget {
  const RiwayatPengajuanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            // Filter button
            Align(
              alignment: Alignment.centerLeft,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Colors.grey),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {},
                icon: const Icon(Icons.filter_list, color: Colors.black),
                label: Text(
                  "Filters",
                  style: GoogleFonts.poppins(color: Colors.black),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Table
            Table(
              border: TableBorder.symmetric(
                inside: const BorderSide(color: Colors.grey),
              ),
              columnWidths: const {
                0: FlexColumnWidth(2),
                1: FlexColumnWidth(2),
                2: FlexColumnWidth(2),
                3: FlexColumnWidth(2),
                4: FlexColumnWidth(2),
              },
              children: [
                TableRow(
                  decoration: const BoxDecoration(color: Color(0xFFF2F2F2)),
                  children: [
                    _buildHeaderCell("Tanggal"),
                    _buildHeaderCell("Status"),
                    _buildHeaderCell("Jam"),
                    _buildHeaderCell("Bukti"),
                    _buildHeaderCell("Alasan"),
                  ],
                ),
                ...pengajuanData.map(
                  (data) => TableRow(
                    children: [
                      _buildCell(data["tanggal"] ?? "-"),
                      _buildCell(data["status"] ?? "-"),
                      _buildCell(data["jam"] ?? "-"),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Image.network(
                          data["bukti"]!,
                          width: 40,
                          height: 40,
                          fit: BoxFit.cover,
                        ),
                      ),
                      _buildCell(data["alasan"] ?? "-"),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Pagination
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("1", style: GoogleFonts.poppins(color: Colors.red)),
                const SizedBox(width: 8),
                Text("2", style: GoogleFonts.poppins()),
                const SizedBox(width: 8),
                Text("3", style: GoogleFonts.poppins()),
                const SizedBox(width: 8),
                const Text("..."),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward_ios, size: 14),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Text(
        text,
        style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Text(text, style: GoogleFonts.poppins()),
    );
  }
}
