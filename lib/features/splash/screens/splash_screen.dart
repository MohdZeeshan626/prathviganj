import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/l10n/app_lang.dart';
import '../../../core/router/app_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const cream = Color(0xFFF7F6F3);
  static const navy = Color(0xFF001A3F);
  static const saffron = Color(0xFFFF9933);
  static const indiaGreen = Color(0xFF138808);

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: cream,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
    _timer = Timer(const Duration(milliseconds: 2800), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed(AppRoutes.home);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: cream,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: cream,
        body: _SplashBody(),
      ),
    );
  }
}

class _SplashBody extends StatelessWidget {
  const _SplashBody();

  @override
  Widget build(BuildContext context) {
    const navy = _SplashScreenState.navy;
    return Stack(
      fit: StackFit.expand,
      children: [
        const ColoredBox(color: _SplashScreenState.cream),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 18, 24, 18),
            child: Column(
              children: [
                Image.asset(
                  'assets/images/up_logo.png',
                  height: 86,
                  fit: BoxFit.contain,
                  filterQuality: FilterQuality.high,
                  errorBuilder: (_, _, _) => const Icon(
                    Icons.account_balance_rounded,
                    size: 72,
                    color: navy,
                  ),
                ).animate().fadeIn(duration: 280.ms),
                const SizedBox(height: 14),
                const Text(
                  'Nagar Panchayat',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: navy,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    height: 1.15,
                    letterSpacing: -0.3,
                  ),
                ),
                const Text(
                  'Prithviganj',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: navy,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    height: 1.15,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'नगर पंचायत पृथ्वीगंज',
                  textAlign: TextAlign.center,
                  locale: const Locale('hi', 'IN'),
                  style: _hi(
                    size: 15,
                    weight: FontWeight.w500,
                    height: 1.5,
                    color: const Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 14),
                const _FlagDotsRule(),
                const SizedBox(height: 22),
                const _BrandCard(),
                const SizedBox(height: 16),
                Text(
                  context.t('splash_motto_lead'),
                  textAlign: TextAlign.center,
                  style: _hi(size: 15, weight: FontWeight.w800, height: 1.4),
                ),
                const SizedBox(height: 4),
                Text(
                  context.t('splash_motto_sub'),
                  textAlign: TextAlign.center,
                  style: _hi(
                    size: 13,
                    weight: FontWeight.w500,
                    height: 1.4,
                    color: const Color(0xFF6B7280),
                  ),
                ),
                const Spacer(flex: 3),
                const SizedBox(
                  width: 30,
                  height: 30,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.8,
                    color: navy,
                    backgroundColor: Color(0xFFE4E2DC),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  context.t('splash_init'),
                  style: const TextStyle(
                    color: Color(0xFF9CA3AF),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.6,
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
        const Align(
          alignment: Alignment.bottomCenter,
          child: _AnimatedFlagBar(),
        ),
      ],
    );
  }
}

class _AnimatedFlagBar extends StatefulWidget {
  const _AnimatedFlagBar();

  @override
  State<_AnimatedFlagBar> createState() => _AnimatedFlagBarState();
}

class _AnimatedFlagBarState extends State<_AnimatedFlagBar> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 2400))..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = _controller.value;
        return SizedBox(
          height: 4,
          width: double.infinity,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment(-1.5 + (t * 3), 0),
                end: Alignment(0.5 + (t * 3), 0),
                colors: const [
                  _SplashScreenState.saffron,
                  Colors.white,
                  _SplashScreenState.indiaGreen,
                  _SplashScreenState.saffron,
                  Colors.white,
                  _SplashScreenState.indiaGreen,
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _FlagDotsRule extends StatelessWidget {
  const _FlagDotsRule();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Divider(color: Colors.grey.shade300, thickness: 1, height: 1)),
        const SizedBox(width: 10),
        _dot(_SplashScreenState.saffron),
        const SizedBox(width: 6),
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFD1D5DB)),
          ),
        ),
        const SizedBox(width: 6),
        _dot(_SplashScreenState.indiaGreen),
        const SizedBox(width: 10),
        Expanded(child: Divider(color: Colors.grey.shade300, thickness: 1, height: 1)),
      ],
    );
  }

  static Widget _dot(Color color) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _BrandCard extends StatelessWidget {
  const _BrandCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: _SplashScreenState.navy.withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8, 4, 10, 4),
                child: Image.asset(
                  'assets/images/swachh_bharat.png',
                  height: 78,
                  fit: BoxFit.contain,
                  filterQuality: FilterQuality.high,
                ),
              ),
            ),
            VerticalDivider(
              width: 1,
              thickness: 1,
              color: Colors.grey.shade200,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 4, 8, 4),
                child: Image.asset(
                  'assets/images/digital_india.png',
                  height: 58,
                  fit: BoxFit.contain,
                  filterQuality: FilterQuality.high,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

TextStyle _hi({
  required double size,
  FontWeight weight = FontWeight.w400,
  double height = 1.3,
  Color color = _SplashScreenState.navy,
}) {
  return TextStyle(
    fontFamily: 'NotoSansDevanagari',
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
    letterSpacing: 0,
  );
}
