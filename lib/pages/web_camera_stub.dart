import 'package:flutter/material.dart';

// Stub implementation used on non-web platforms so imports don't fail.
class WebCameraWidget extends StatefulWidget {
  const WebCameraWidget({Key? key}) : super(key: key);

  @override
  WebCameraWidgetState createState() => WebCameraWidgetState();
}

class WebCameraWidgetState extends State<WebCameraWidget> {
  Future<String?> capture() async {
    return null;
  }

  Future<String?> captureAndDownload([String filename = 'selfie.png']) async {
    // no-op on non-web platforms
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Container(color: Colors.black, child: Center(child: Icon(Icons.person, color: Colors.white24, size: 120)));
  }
}
