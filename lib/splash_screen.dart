import 'dart:async';
import 'dart:math';
import 'dart:ui' show lerpDouble;
import 'package:flutter/material.dart';
import 'login.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  late final Animation<double> _scale;
  late final Animation<double> _opacity;
  late final Animation<double> _rotate;
  late final Animation<double> _shimmerShift;
  final _particles = <_Particle>[];
  final int _particleCount = 38;
  final Random _rnd = Random();

  @override
  void initState() {
    super.initState();

    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );

    _scale = TweenSequence([
      TweenSequenceItem(
        tween: Tween(
          begin: .8,
          end: 1.08,
        ).chain(CurveTween(curve: Curves.easeOutCubic)),
        weight: 55,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.08,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.easeOutBack)),
        weight: 45,
      ),
    ]).animate(_c);

    _opacity = CurvedAnimation(
      parent: _c,
      curve: const Interval(0.0, 0.45, curve: Curves.easeOut),
    );

    _rotate = Tween(
      begin: -0.03,
      end: 0.01,
    ).chain(CurveTween(curve: Curves.easeInOutSine)).animate(_c);

    _shimmerShift = CurvedAnimation(
      parent: _c,
      curve: const Interval(.2, 1.0, curve: Curves.linear),
    );

    _initParticles();

    _c.addListener(() {
      // refresh for particles
      setState(() {});
    });

    _c.forward();

    // Navigasi setelah animasi sedikit lewat
    Future.delayed(const Duration(milliseconds: 6000), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 650),
          pageBuilder:
              (_, a, b) => FadeTransition(opacity: a, child: const LoginPage()),
        ),
      );
    });
  }

  void _initParticles() {
    for (int i = 0; i < _particleCount; i++) {
      _particles.add(
        _Particle(
          startTime: _rnd.nextDouble(),
          // positions normalized
          dx: _rnd.nextDouble(),
          dy: _rnd.nextDouble(),
          radius: lerpDouble(1.2, 3.8, _rnd.nextDouble())!,
          speed: lerpDouble(.12, .55, _rnd.nextDouble())!,
          twinkleFreq: lerpDouble(2.5, 6.5, _rnd.nextDouble())!,
        ),
      );
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final logo = Image.asset(
      "assets/img/logokfc.png",
      width: 170,
      filterQuality: FilterQuality.high,
    );

    return Scaffold(
      body: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          return Stack(
            fit: StackFit.expand,
            children: [
              _AnimatedLuxuryBackground(progress: _c.value),
              CustomPaint(painter: _ParticlePainter(_particles, _c.value)),
              Center(
                child: Transform.rotate(
                  angle: _rotate.value,
                  child: Transform.scale(
                    scale: _scale.value,
                    child: Opacity(
                      opacity: _opacity.value,
                      child: _GoldShimmer(
                        shimmer: _shimmerShift.value,
                        child: logo,
                      ),
                    ),
                  ),
                ),
              ),
              // Soft vignette
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    radius: 1.0,
                    colors: [Colors.transparent, Colors.black.withOpacity(.25)],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _AnimatedLuxuryBackground extends StatelessWidget {
  final double progress;
  const _AnimatedLuxuryBackground({required this.progress});

  @override
  Widget build(BuildContext context) {
    // Gradient shift
    final t = Curves.easeInOutCubic.transform(progress.clamp(0, 1));
    final alignment = Alignment(
      lerpDouble(-1, 1, t)!,
      lerpDouble(1, -1, t * .6)!,
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: alignment,
          end: -alignment,
          colors: [
            const Color(0xFF7a0202),
            const Color(0xFFa80707),
            const Color(0xFFd61212),
            const Color(0xFF7a0202),
          ],
          stops: const [0.0, 0.35, 0.7, 1.0],
        ),
      ),
      child: Container(
        foregroundDecoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.white.withOpacity(.12 * (1 - t)),
              Colors.transparent,
              Colors.white.withOpacity(.10 * (1 - t)),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
    );
  }
}

class _GoldShimmer extends StatelessWidget {
  final Widget child;
  final double shimmer; // 0..1
  const _GoldShimmer({required this.child, required this.shimmer});

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (rect) {
        final width = rect.width;
        // geser dari -0.2..1.2 agar lewat penuh
        final dx = (shimmer * 1.4 - .2) * width;
        return LinearGradient(
          begin: Alignment.centerLeft,
          colors: const [
            Color(0x55FFD57A),
            Color(0xFFFFFFFF),
            Color(0x55FFD57A),
          ],
          stops: const [0.25, 0.5, 0.75],
          transform: _GradientTranslation(Offset(dx, 0)),
        ).createShader(rect);
      },
      blendMode: BlendMode.srcATop,
      child: child,
    );
  }
}

class _GradientTranslation extends GradientTransform {
  final Offset offset;
  const _GradientTranslation(this.offset);

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) {
    return Matrix4.identity()..translate(offset.dx, offset.dy);
  }
}

class _Particle {
  final double startTime;
  final double dx;
  final double dy;
  final double radius;
  final double speed;
  final double twinkleFreq;

  _Particle({
    required this.startTime,
    required this.dx,
    required this.dy,
    required this.radius,
    required this.speed,
    required this.twinkleFreq,
  });
}

class _ParticlePainter extends CustomPainter {
  final List<_Particle> particles;
  final double globalT;
  _ParticlePainter(this.particles, this.globalT);

  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
    for (final p in particles) {
      // Looping progress per particle
      double local = (globalT * p.speed + p.startTime) % 1.0;
      // Slight upward drift
      final y = (p.dy - local * .25) % 1.0;
      final x = p.dx + sin((local + p.startTime) * pi * 2) * 0.02;

      // Twinkle alpha
      final twinkle = (sin((local + p.startTime) * pi * p.twinkleFreq) + 1) / 2;
      final alpha =
          lerpDouble(0, 0.9, twinkle)! *
          Curves.easeInOut.transform(local.clamp(0, 1));

      paint.color = Color.lerp(
        const Color(0xFFFFD777),
        const Color(0xFFFFF5C8),
        twinkle,
      )!.withOpacity(alpha);

      final offset = Offset(x * size.width, y * size.height);
      canvas.drawCircle(offset, p.radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _ParticlePainter oldDelegate) =>
      oldDelegate.globalT != globalT;
}
