import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'bottom_bar.dart';

// Web-specific camera widget
import 'web_camera_stub.dart'
  if (dart.library.html) 'web_camera.dart';

class CameraSelfiePage extends StatefulWidget {
  const CameraSelfiePage({super.key});

  @override
  State<CameraSelfiePage> createState() => _CameraSelfiePageState();
}

class _CameraSelfiePageState extends State<CameraSelfiePage> {
  CameraController? _controller;
  Future<void> _initializeControllerFuture = Future.value();
  int currentIndex = 1; // default Selfie
  final GlobalKey webCameraKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _initializeControllerFuture = _initCamera();
  }

  Future<void> _initCamera() async {
    if (kIsWeb) return;

    try {
      final cameras = await availableCameras();
      final frontCamera = cameras.firstWhere(
        (camera) => camera.lensDirection == CameraLensDirection.front,
      );

      _controller = CameraController(
        frontCamera,
        ResolutionPreset.high,
        enableAudio: false,
      );

      await _controller!.initialize();
    } catch (e) {
      debugPrint("Error init camera: $e");
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _takePicture() async {
    await _initializeControllerFuture;
    try {
      if (kIsWeb) {
        final state = webCameraKey.currentState as dynamic;
        if (state != null) {
          await state.captureAndDownload('selfie.png');
        }
        return;
      }
      if (_controller == null || !_controller!.value.isInitialized) return;
      final image = await _controller!.takePicture();
      debugPrint('Foto disimpan di: ${image.path}');
    } catch (e) {
      debugPrint("Gagal ambil foto: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        bottom: false,
        child: FutureBuilder<void>(
          future: _initializeControllerFuture,
          builder: (context, snapshot) {
            Widget preview;

            // Mobile Camera
            if (_controller != null &&
                _controller!.value.isInitialized &&
                snapshot.connectionState == ConnectionState.done) {
              preview = AspectRatio(
                aspectRatio: 2 / 5,
                child: Transform.scale(
                  scaleX: -1,
                  child: CameraPreview(_controller!),
                ),
              );
            }
            // Web Camera
            else if (kIsWeb) {
              preview = AspectRatio(
                aspectRatio: 3 / 5,
                child: WebCameraWidget(key: webCameraKey),
              );
            }
            // Fallback (tanpa kamera)
            else {
              preview = AspectRatio(
                aspectRatio: 3 / 5,
                child: Container(
                  color: Colors.black,
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.person,
                    size: size.width * 0.25,
                    color: Colors.white24,
                  ),
                ),
              );
            }

            return Stack(
              fit: StackFit.expand,
              children: [
                Center(child: preview),

                // Flash icon presisi di atas
                Positioned(
                  top: size.height * 0.04, // lebih turun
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

                // Bottom bar
                BottomBar(
                  currentIndex: currentIndex,
                  onTabSelected: (i) => setState(() => currentIndex = i),
                  onCapture: _takePicture,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

