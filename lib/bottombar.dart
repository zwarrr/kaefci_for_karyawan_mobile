import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BotombarPage extends StatefulWidget {
  const BotombarPage({super.key});

  @override
  State<BotombarPage> createState() => _BotombarPageState();
}

class _BotombarPageState extends State<BotombarPage> {
  int _selectedIndex = 0;
  int _hoverIndex = -1;

  final List<_NavItem> navItems = const [
    _NavItem(
      title: 'Beranda',
  iconUrl: 'https://img.icons8.com/ios-filled/50/000000/home.png',
    ),
    _NavItem(
      title: 'Flash Sale',
  iconUrl: 'https://img.icons8.com/ios-filled/50/000000/clock--v1.png',
    ),
    _NavItem(
      title: 'Notifikasi',
  iconUrl: 'https://img.icons8.com/ios-filled/50/000000/bell.png',
      showDot: true,
    ),
    _NavItem(
      title: 'Profile',
  iconUrl: 'https://img.icons8.com/ios-filled/50/000000/user.png',
    ),
  ];

  static const Color inactiveColor = Colors.black;
  static const Color accentRed = Colors.red;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: navItems.asMap().entries.map((entry) {
          final idx = entry.key;
          final item = entry.value;
          final bool isActive = idx == _selectedIndex;
          final bool isHovering = idx == _hoverIndex;

          // Colors: only black, white and red are used.
          final double indicatorWidth = isActive ? 24.0 : (isHovering ? 12.0 : 0.0);

          return MouseRegion(
            onEnter: (_) => setState(() => _hoverIndex = idx),
            onExit: (_) => setState(() => _hoverIndex = -1),
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () => setState(() => _selectedIndex = idx),
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // icon with optional red rounded background when active/hover
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: (isActive || isHovering) ? accentRed : Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          alignment: Alignment.center,
                          child: Image.network(
                            item.iconUrl,
                            width: 18,
                            height: 18,
                            // when active/hover, icon should be white; otherwise inactiveColor
                            color: (isActive || isHovering) ? Colors.white : inactiveColor,
                          ),
                        ),
                      if (item.showDot)
                        Positioned(
                          top: -6,
                          right: -6,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  // visually hide the label to match the provided design while keeping
                  // the semantics of having a label available in the widget tree.
                  Text(
                    item.title,
                    style: GoogleFonts.poppins(
                      fontSize: 0,
                      fontWeight: FontWeight.w600,
                      color: Colors.transparent,
                      decoration: TextDecoration.none,
                    ),
                  ),
                  const SizedBox(height: 4),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 160),
                    curve: Curves.easeOut,
                    height: 2,
                    width: indicatorWidth,
                    decoration: BoxDecoration(
                      color: indicatorWidth > 0 ? accentRed : Colors.transparent,
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _NavItem {
  final String title;
  final String iconUrl;
  final bool showDot;

  const _NavItem({
    required this.title,
    required this.iconUrl,
    this.showDot = false,
  });
}
