import 'dart:ui' show ImageFilter; // for blur effects
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:google_fonts/google_fonts.dart';
import 'status_pengajuan.dart';
import 'form_izin.dart';
import 'riwayat_absensi.dart';
import 'bottombar.dart';
import 'payroll.dart';
import 'pages/camera_selfie.dart';

void main() {
  runApp(const Dashboard());
}

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KFC Schedule',
      theme: ThemeData(
        primaryColor: const Color(0xFFE3002C),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE3002C),
          primary: const Color(0xFFE3002C),
        ),
        useMaterial3: true,
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      home: const ScheduleScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final scale = (width / 390).clamp(.85, 1.1);
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: Stack(
        children: [
          // background gradient subtle
          Positioned.fill(
            child: DecoratedBox(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFFFFF5F5), Colors.white],
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            // disable scrolling on web while keeping normal behavior on mobile
            physics: kIsWeb ? const NeverScrollableScrollPhysics() : null,
            child: Column(
              children: [
                SizedBox(
                  height: 14 * scale + MediaQuery.of(context).padding.top,
                ),
                _HeaderSection(scale: scale),
                SizedBox(height: 40 * scale), // space after floating pill
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16 * scale),
                  child: Column(
                    children: [
                      _UserInfoBar(scale: scale),
                      SizedBox(height: 28 * scale),
                      // move shortcuts higher so they are visually separated from the fixed presence button
                      _ShortcutRow(scale: scale),
                      SizedBox(height: 28 * scale),
                      // reserve space at bottom so content is not covered by the fixed button
                      SizedBox(height: 220 * scale),
                      SizedBox(height: 100 * scale),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Fixed presence button: always visible above the bottom bar
          Positioned(
            left: 16 * scale,
            right: 16 * scale,
            bottom: 20 * scale + MediaQuery.of(context).padding.bottom,
            child: Center(
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: Icon(Icons.login, color: Colors.white, size: 18 * scale),
                  label: Text(
                    'Presensi masuk',
                    style: GoogleFonts.poppins(
                      fontSize: 16 * scale,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: EdgeInsets.symmetric(vertical: 16 * scale),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18 * scale)),
                    elevation: 8 * scale,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CameraSelfiePage()),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const BotombarPage(),
    );
  }
}

// ====== Modular Luxury Components (similar to earlier design) ======
class _HeaderSection extends StatelessWidget {
  final double scale;
  const _HeaderSection({required this.scale});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16 * scale),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(
              16 * scale,
              20 * scale,
              16 * scale,
              74 * scale,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22 * scale),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.06),
                  blurRadius: 24 * scale,
                  offset: Offset(0, 8 * scale),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 56 * scale,
                  height: 56 * scale,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFFE3002C), width: 2 * scale),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(.06),
                        blurRadius: 8 * scale,
                        offset: Offset(0, 4 * scale),
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 28 * scale,
                    backgroundColor: Colors.white,
                    backgroundImage: const AssetImage('assets/img/logokfc.png'),
                  ),
                ),
                SizedBox(width: 14 * scale),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'KFC (Kentucky Fried Chicken)',
                        style: GoogleFonts.poppins(
                          fontSize: 15 * scale,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFFE3002C),
                        ),
                      ),
                      SizedBox(height: 6 * scale),
                      Text(
                        'panas dan berantakan proses bro, biar lo macting sempurna!',
                        style: GoogleFonts.poppins(
                          fontSize: 12 * scale,
                          color: Colors.black54,
                          height: 1.25,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: -32 * scale,
            left: 30 * scale,
            right: 30 * scale,
            child: _SchedulePill(scale: scale),
          ),
        ],
      ),
    );
  }
}

class _SchedulePill extends StatelessWidget {
  final double scale;
  const _SchedulePill({required this.scale});

  @override
  Widget build(BuildContext context) {
  return ClipRRect(
      borderRadius: BorderRadius.circular(24 * scale),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16 * scale, sigmaY: 16 * scale),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: 26 * scale,
            vertical: 16 * scale,
          ),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(.95),
            borderRadius: BorderRadius.circular(24 * scale),
            border: Border.all(
              color: const Color(0xFFFFD77A).withOpacity(.55),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.06),
                blurRadius: 20 * scale,
                offset: Offset(0, 8 * scale),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Jadwal Anda Hari ini',
                style: GoogleFonts.poppins(
                  fontSize: 13 * scale,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 12 * scale),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.schedule, size: 18 * scale),
                  SizedBox(width: 4 * scale),
                  Text(
                    '08:00',
                    style: GoogleFonts.poppins(fontSize: 13 * scale),
                  ),
                  SizedBox(width: 16 * scale),
                  Text('•••', style: TextStyle(letterSpacing: 2 * scale)),
                  SizedBox(width: 16 * scale),
                  Icon(Icons.access_time_filled, size: 18 * scale),
                  SizedBox(width: 4 * scale),
                  Text(
                    '17:00',
                    style: GoogleFonts.poppins(fontSize: 13 * scale),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _UserInfoBar extends StatefulWidget {
  final double scale;
  const _UserInfoBar({required this.scale, Key? key}) : super(key: key);

  @override
  State<_UserInfoBar> createState() => _UserInfoBarState();
}

class _UserInfoBarState extends State<_UserInfoBar> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final scale = widget.scale;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        padding: EdgeInsets.symmetric(horizontal: 12 * scale, vertical: 8 * scale),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14 * scale),
          boxShadow: _hover
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(.10),
                    blurRadius: 18 * scale,
                    offset: Offset(0, 8 * scale),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(.03),
                    blurRadius: 8 * scale,
                    offset: Offset(0, 4 * scale),
                  ),
                ],
          border: Border.all(color: _hover ? Colors.red.withOpacity(.10) : Colors.transparent),
        ),
        transform: Matrix4.identity()..translate(0, _hover ? -6 * scale : 0)..scale(_hover ? 1.01 : 1.0),
        child: Row(
          children: [
            Container(
              width: 46 * scale,
              height: 46 * scale,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.red.withOpacity(.9), width: 1.6),
              ),
              child: CircleAvatar(
                backgroundColor: Colors.white,
                backgroundImage: const AssetImage('assets/img/logokfc.png'),
              ),
            ),
            SizedBox(width: 12 * scale),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Mochamad Izwar Ali',
                    style: GoogleFonts.poppins(fontSize: 14 * scale, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 4 * scale),
                  Text(
                    'software engineering',
                    style: GoogleFonts.poppins(fontSize: 12 * scale, color: Colors.black54),
                  ),
                ],
              ),
            ),
            SizedBox(width: 8 * scale),
            InkWell(
              onTap: () {},
              borderRadius: BorderRadius.circular(24 * scale),
              hoverColor: Colors.red.withOpacity(.08),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 14 * scale, vertical: 6 * scale),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(24 * scale),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.red.withOpacity(.18),
                      blurRadius: 10 * scale,
                      offset: Offset(0, 4 * scale),
                    ),
                  ],
                ),
                child: Text(
                  'Aktifitas',
                  style: GoogleFonts.poppins(fontSize: 12 * scale, fontWeight: FontWeight.w600, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LastPresenceCard extends StatefulWidget {
  final double scale;
  const _LastPresenceCard({required this.scale, Key? key}) : super(key: key);

  @override
  State<_LastPresenceCard> createState() => _LastPresenceCardState();
}

class _LastPresenceCardState extends State<_LastPresenceCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final scale = widget.scale;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        transform: Matrix4.identity()..translate(0, _hover ? -6 * scale : 0)..scale(_hover ? 1.01 : 1.0),
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: 16 * scale,
          vertical: 14 * scale,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18 * scale),
          border: Border.all(color: _hover ? Colors.red.withOpacity(.18) : Colors.red, width: 1),
          boxShadow: _hover
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(.10),
                    blurRadius: 18 * scale,
                    offset: Offset(0, 8 * scale),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.red.withOpacity(.10),
                    blurRadius: 14 * scale,
                    offset: Offset(0, 6 * scale),
                  ),
                ],
        ),
        child: Row(
          children: [
            Icon(Icons.logout, color: Colors.red, size: 22 * scale),
            SizedBox(width: 12 * scale),
            Expanded(
              child: Text(
                'Presensi keluar - Rab, 30 June 2030 17:00',
                style: GoogleFonts.poppins(
                  fontSize: 12 * scale,
                  fontWeight: FontWeight.w600,
                  color: Colors.red,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShortcutRow extends StatelessWidget {
  final double scale;
  const _ShortcutRow({required this.scale, Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
  return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _ShortcutItem(
          icon: Icons.note_alt,
          title: 'Izin',
          scale: scale,
          onTap:
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const IzinPage()),
              ),
        ),
        _ShortcutItem(
          icon: Icons.payment,
          title: 'Payroll',
          scale: scale,
          onTap:
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PayrollPage()),
              ),
        ),
        _ShortcutItem(
          icon: Icons.history,
          title: 'Riwayat',
          scale: scale,
          onTap:
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RiwayatAbsensiPage()),
              ),
        ),
      ],
    );
  }
}

class _ShortcutItem extends StatefulWidget {
  final IconData icon;
  final String title;
  final double scale;
  final VoidCallback onTap;
  const _ShortcutItem({
    required this.icon,
    required this.title,
    required this.scale,
    required this.onTap,
    Key? key,
  }) : super(key: key);

  @override
  State<_ShortcutItem> createState() => _ShortcutItemState();
}

class _ShortcutItemState extends State<_ShortcutItem> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final icon = widget.icon;
    final title = widget.title;
    final scale = widget.scale;
    final onTap = widget.onTap;
    final bool showBadge = title.toLowerCase() == 'riwayat' && pendingPengajuanCount() > 0;
    final int badge = pendingPengajuanCount();

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        transform: Matrix4.identity()..translate(0, _hover ? -6 * scale : 0)..scale(_hover ? 1.02 : 1.0),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(18 * scale),
            hoverColor: Colors.red.withOpacity(.06),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(14 * scale),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18 * scale),
                    border: Border.all(color: _hover ? Colors.red.withOpacity(.9) : Colors.red.withOpacity(.6), width: 1.4),
                    boxShadow: _hover
                        ? [
                            BoxShadow(
                              color: Colors.black.withOpacity(.08),
                              blurRadius: 14 * scale,
                              offset: Offset(0, 8 * scale),
                            ),
                          ]
                        : [
                            BoxShadow(
                              color: Colors.black.withOpacity(.04),
                              blurRadius: 10 * scale,
                              offset: Offset(0, 6 * scale),
                            ),
                          ],
                  ),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        padding: EdgeInsets.all(10 * scale),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14 * scale),
                        ),
                        child: Icon(icon, color: Colors.red, size: 30 * scale),
                      ),
                      if (showBadge)
                        Positioned(
                          top: -6,
                          right: -6,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 5 * scale,
                              vertical: 2 * scale,
                            ),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.all(Radius.circular(12)),
                            ),
                            child: Text(
                              badge.toString(),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10 * scale,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                SizedBox(height: 8 * scale),
                Text(title, style: GoogleFonts.poppins(fontSize: 12 * scale, color: Colors.red)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PresenceInButton extends StatefulWidget {
  final double scale;
  const _PresenceInButton({required this.scale, Key? key}) : super(key: key);

  @override
  State<_PresenceInButton> createState() => _PresenceInButtonState();
}

class _PresenceInButtonState extends State<_PresenceInButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final scale = widget.scale;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        transform: Matrix4.identity()..translate(0, _hover ? -6 * scale : 0)..scale(_hover ? 1.01 : 1.0),
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18 * scale),
          boxShadow: _hover
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(.10),
                    blurRadius: 18 * scale,
                    offset: Offset(0, 8 * scale),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(.03),
                    blurRadius: 8 * scale,
                    offset: Offset(0, 4 * scale),
                  ),
                ],
          border: Border.all(color: _hover ? Colors.red.withOpacity(.12) : Colors.transparent, width: 1),
        ),
        child: ElevatedButton(
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all<Color>(Colors.red),
            overlayColor: WidgetStateProperty.resolveWith<Color?>((states) {
              if (states.contains(WidgetState.hovered) || states.contains(WidgetState.pressed)) {
                return Colors.red.withOpacity(.12);
              }
              return null;
            }),
            padding: WidgetStateProperty.all(EdgeInsets.symmetric(vertical: 18 * scale)),
            shape: WidgetStateProperty.all(RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18 * scale),
            )),
            elevation: WidgetStateProperty.all(6 * scale),
            shadowColor: WidgetStateProperty.all(Colors.redAccent.withOpacity(.4)),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CameraSelfiePage()),
            );
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.login, color: Colors.white, size: 18 * scale),
              SizedBox(width: 10 * scale),
              Text(
                'Presensi masuk',
                style: GoogleFonts.poppins(
                  fontSize: 16 * scale,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
