import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:qr_code_scanner/qr_code_scanner.dart';

import 'bottom_bar.dart';

// Web-specific camera widget
import 'web_camera_stub.dart'
  if (dart.library.html) 'web_camera.dart';

class CameraQRPage extends StatefulWidget {
  const CameraQRPage({super.key});

  @override
  State<CameraQRPage> createState() => _CameraQRPageState();
}

class _CameraQRPageState extends State<CameraQRPage> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  QRViewController? qrController;
  String? qrText;

  int currentIndex = 1;

  final GlobalKey webCameraKey = GlobalKey();

  @override
  void dispose() {
    qrController?.dispose();
    super.dispose();
  }

  void _onQRViewCreated(QRViewController controller) {
    qrController = controller;
    controller.scannedDataStream.listen((scanData) {
      if (scanData.code != null && scanData.code != qrText) {
        setState(() {
          qrText = scanData.code;
        });

        debugPrint('QR Code ditemukan: $qrText');

        // Munculkan dialog QR
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('QR Code Terdeteksi'),
            content: Text(qrText!),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  qrController?.resumeCamera();
                },
                child: const Text('Scan Lagi'),
              ),
            ],
          ),
        );

        // Untuk sekali scan saja, uncomment jika ingin:
        // qrController?.pauseCamera();
      }
    });
  }

  Future<void> _takePicture() async {
    if (qrController != null) {
      if (qrText == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('QR belum terbaca')),
        );
        return;
      }

      await qrController!.pauseCamera();
      debugPrint('QR Code diambil: $qrText');

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('QR Code: $qrText')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    Widget preview;

    if (kIsWeb) {
      preview = AspectRatio(
        aspectRatio: 3 / 5,
        child: WebCameraWidget(key: webCameraKey),
      );
    } else {
      preview = AspectRatio(
        aspectRatio: 2 / 5,
        child: QRView(
          key: qrKey,
          onQRViewCreated: _onQRViewCreated,
          overlay: QrScannerOverlayShape(
            borderColor: Colors.red,
            borderRadius: 10,
            borderLength: 30,
            borderWidth: 10,
            cutOutSize: 250,
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        bottom: false,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Center(child: preview),

            Positioned(
              top: size.height * 0.04,
              left: 0,
              right: 0,
              child: SafeArea(
                child: Icon(
                  Icons.flash_on,
                  color: Colors.white,
                  size: size.width * 0.07,
                ),
              ),
            ),

            BottomBar(
              currentIndex: currentIndex,
              onTabSelected: (i) => setState(() => currentIndex = i),
              onCapture: _takePicture,
            ),
          ],
        ),
      ),
    );
  }
}
