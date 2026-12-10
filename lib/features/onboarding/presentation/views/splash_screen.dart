import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../widgets/splash_content.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, this.onCompleted});

  final VoidCallback? onCompleted;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _circleController;
  late final AnimationController _logoController;

  late final Animation<double> _circleAnimation;
  late final Animation<double> _logoOpacityAnimation;
  late final Animation<double> _logoScaleAnimation;

  @override
  void initState() {
    super.initState();

    _circleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _circleAnimation = CurvedAnimation(
      parent: _circleController,
      curve: Curves.easeInOutCubic,
    );

    _logoOpacityAnimation = CurvedAnimation(
      parent: _logoController,
      curve: Curves.easeIn,
    );

    _logoScaleAnimation = Tween<double>(begin: 0.75, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeOutBack),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _playAnimation();
    });
  }

  Future<void> _playAnimation() async {
    await _circleController.forward();

    if (!mounted) return;

    await _logoController.forward();

    if (!mounted) return;

    await Future.delayed(const Duration(milliseconds: 900));

    if (!mounted) return;

    widget.onCompleted?.call();
  }

  @override
  void dispose() {
    _circleController.dispose();
    _logoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final maxDiameter =
              2 *
              math.sqrt(
                math.pow(constraints.maxWidth / 2, 2) +
                    math.pow(constraints.maxHeight / 2, 2),
              ) *
              1.5;

          return AnimatedBuilder(
            animation: Listenable.merge([
              _circleAnimation,
              _logoOpacityAnimation,
              _logoScaleAnimation,
            ]),
            builder: (context, child) {
              final circleDiameter = Tween<double>(
                begin: 8,
                end: maxDiameter,
              ).transform(_circleAnimation.value);

              return SplashContent(
                circleDiameter: circleDiameter,
                logoOpacity: _logoOpacityAnimation.value,
                logoScale: _logoScaleAnimation.value,
              );
            },
          );
        },
      ),
    );
  }
}
