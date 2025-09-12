import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'camera_selfie.dart';
import 'camera_qr.dart';
import 'camera_fingerprint.dart';


class BottomBar extends StatefulWidget {
  final int currentIndex;
  final ValueChanged<int> onTabSelected;
  final VoidCallback onCapture;

  const BottomBar({
    super.key,
    required this.currentIndex,
    required this.onTabSelected,
    required this.onCapture,
  });

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  List<int> tabOrder = [0, 1, 2]; // [Scan, Selfie, Fingerprint]

  final Duration animationDuration = const Duration(milliseconds: 500);
  final Curve animationCurve = Curves.easeOutBack;

  void _onTabTapped(int index) {
  setState(() {
    int currentIndex = tabOrder.indexOf(index);
    int middleIndex = 1;

    // Swap posisi tab yang diklik dengan yang di tengah
    int temp = tabOrder[middleIndex];
    tabOrder[middleIndex] = tabOrder[currentIndex];
    tabOrder[currentIndex] = temp;
  });

  widget.onTabSelected(index);

  // Navigasi ke halaman sesuai tab
  switch (index) {
    case 0:
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const CameraQRPage()),
      );
      break;
    case 1:
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const CameraSelfiePage()),
      );
      break;
    case 2:
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const FingerprintPage()),
      );
      break;
  }
}


  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final buttonSize = size.width * 0.18;

final List<Alignment> tabAlignments = [
  Alignment(-0.8, -0.85),
  Alignment(0.0, -0.85),
  Alignment(0.8, -0.85),
];


    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        height: size.height * 0.20,
        decoration: const BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Stack(
          children: [
            // Animated Tab Items
            ...List.generate(3, (i) {
              int tabIndex = tabOrder[i];
              bool isSelected = i == 1;

              return AnimatedAlign(
                alignment: tabAlignments[i],
                duration: animationDuration,
                curve: animationCurve,
                child: GestureDetector(
                  onTap: () => _onTabTapped(tabIndex),
                  child: AnimatedScale(
                    duration: animationDuration,
                    scale: isSelected ? 1.2 : 1.0,
                    curve: animationCurve,
                    child: AnimatedOpacity(
                      duration: animationDuration,
                      opacity: isSelected ? 1.0 : 0.7,
                      curve: animationCurve,
                      child: Text(
                        _getTabLabel(tabIndex),
                        style: GoogleFonts.poppins(
                          color: isSelected ? Colors.red : Colors.white,
                          fontSize: 14,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),

            // Tombol capture
            Positioned(
              bottom: size.height * 0.04,
              left: 0,
              right: 0,
              child: Center(
                child: GestureDetector(
                  onTap: widget.onCapture,
                  child: Container(
                    width: buttonSize,
                    height: buttonSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.grey.shade700,
                        width: buttonSize * 0.08,
                      ),
                    ),
                    child: Container(
                      margin: EdgeInsets.all(buttonSize * 0.12),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Tombol Back
            Positioned(
  bottom: size.height * 0.07,
  left: size.width * 0.06,
  child: TextButton(
    onPressed: () => Navigator.pop(context),
    child: Text(
      "Back",
      style: GoogleFonts.poppins(
        color: Colors.white,
        fontSize: 14,
        fontWeight: FontWeight.normal,
      ),
    ),
  ),
),

          ],
        ),
      ),
    );
  }

  String _getTabLabel(int index) {
    switch (index) {
      case 0:
        return 'Scan';
      case 1:
        return 'Selfie';
      case 2:
        return 'Fingerprint';
      default:
        return '';
    }
  }
}
