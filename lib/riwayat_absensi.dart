import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'status_pengajuan.dart';

class RiwayatAbsensiPage extends StatefulWidget {
  const RiwayatAbsensiPage({super.key});

  @override
  State<RiwayatAbsensiPage> createState() => _RiwayatAbsensiPageState();
}

class _RiwayatAbsensiPageState extends State<RiwayatAbsensiPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, String>> absensiData = [
    {
      "tanggal": "01-01-2020",
      "status": "Hadir",
      "masuk": "08:00",
      "keluar": "17:00",
      "catatan": "-",
    },
    {
      "tanggal": "02-01-2020",
      "status": "Hadir",
      "masuk": "08:15",
      "keluar": "18:00",
      "catatan": "-",
    },
    {
      "tanggal": "03-01-2020",
      "status": "Telat",
      "masuk": "08:20",
      "keluar": "20:00",
      "catatan": "Lembur",
    },
    {
      "tanggal": "04-01-2020",
      "status": "-",
      "masuk": "-",
      "keluar": "-",
      "catatan": "-",
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.red),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Riwayat",
          style: GoogleFonts.poppins(
            color: Colors.red,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          // TabBar
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: TabBar(
                    controller: _tabController,
                    indicatorColor: Colors.red,
                    labelColor: Colors.red,
                    unselectedLabelColor: Colors.grey,
                    labelStyle: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    tabs: const [
                      Tab(text: "Absensi"),
                      Tab(text: "Status pengajuan"),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // 📌 Tab Absensi
                _buildAbsensiTable(),

                // 📌 Tab Status Pengajuan
                // Status pengajuan tab (swipe kanan) reuse existing component
                const RiwayatPengajuanPage(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAbsensiTable() {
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
                onPressed: () {
                  // TODO: Aksi filter
                },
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
                _buildHeaderRow(),
                ...absensiData.map((data) => _buildDataRow(data)),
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

  TableRow _buildHeaderRow() {
    return TableRow(
      decoration: const BoxDecoration(color: Color(0xFFF2F2F2)),
      children: [
        _buildHeaderCell("Tanggal"),
        _buildHeaderCell("Status"),
        _buildHeaderCell("Masuk"),
        _buildHeaderCell("Keluar"),
        _buildHeaderCell("Catatan"),
      ],
    );
  }

  TableRow _buildDataRow(Map<String, String> data) {
    return TableRow(
      children: [
        _buildCell(data["tanggal"] ?? "-"),
        _buildCell(data["status"] ?? "-"),
        _buildCell(data["masuk"] ?? "-"),
        _buildCell(data["keluar"] ?? "-"),
        _buildCell(data["catatan"] ?? "-"),
      ],
    );
  }

  Widget _buildHeaderCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Text(
        text,
        style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 12),
      ),
    );
  }

  Widget _buildCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Text(text, style: GoogleFonts.poppins(fontSize: 12)),
    );
  }
}
