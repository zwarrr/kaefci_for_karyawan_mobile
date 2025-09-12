import 'dart:html' as html;
import 'dart:ui' as ui; // web only
import 'package:flutter/material.dart';

class WebCameraWidget extends StatefulWidget {
  const WebCameraWidget({Key? key}) : super(key: key);

  @override
  WebCameraWidgetState createState() => WebCameraWidgetState();
}

class WebCameraWidgetState extends State<WebCameraWidget> {
  late final String _viewId;
  html.VideoElement? _video;

  @override
  void initState() {
    super.initState();
    _viewId = 'web-camera-${DateTime.now().microsecondsSinceEpoch}';

    _video = html.VideoElement()
      ..autoplay = true
      ..muted = true
      ..playsInline = true
      ..style.objectFit = 'cover'
  // mirror preview like a front-facing mobile camera
  ..style.transform = 'scaleX(-1)';

    // request camera access and attach to video element (prefer front-facing user camera)
    final constraints = {
      'video': {
        'facingMode': 'user'
      }
    };

    html.window.navigator.mediaDevices?.getUserMedia(constraints).then((stream) {
      _video!.srcObject = stream;
      _video!.play();
      setState(() {});
    }).catchError((e) {
      // ignore errors; preview will remain empty
      // print(e);
    });

    // register a platform view for the video element
    // ignore: undefined_prefixed_name
    ui.platformViewRegistry.registerViewFactory(_viewId, (int viewId) => _video!);
  }

  /// Capture a snapshot from the video element as a data URL (PNG).
  Future<String?> capture() async {
    try {
      if (_video == null) return null;
      final w = _video!.videoWidth;
      final h = _video!.videoHeight;
      if (w == 0 || h == 0) return null;

      final canvas = html.CanvasElement(width: w, height: h);
      final ctx = canvas.context2D;
      ctx.drawImageScaled(_video!, 0, 0, w, h);
      final dataUrl = canvas.toDataUrl('image/png');
      return dataUrl;
    } catch (e) {
      return null;
    }
  }

  /// Capture and trigger a download of the snapshot as a PNG file (web only).
  Future<String?> captureAndDownload([String filename = 'selfie.png']) async {
    try {
      final dataUrl = await capture();
      if (dataUrl == null) return null;
      final anchor = html.document.createElement('a') as html.AnchorElement
        ..href = dataUrl
        ..download = filename
        ..style.display = 'none';
      html.document.body?.append(anchor);
      anchor.click();
      anchor.remove();
      return dataUrl;
    } catch (e) {
      return null;
    }
  }

  @override
  void dispose() {
    try {
      final stream = _video?.srcObject;
      if (stream is html.MediaStream) {
        stream.getTracks().forEach((t) => t.stop());
      }
    } catch (_) {}
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // HtmlElementView will render the registered video element
    return HtmlElementView(viewType: _viewId);
  }
}

extension on html.VideoElement {
  set playsInline(bool playsInline) {}
}
