import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingPageContent extends StatelessWidget {
  const OnboardingPageContent({
    super.key,
    required this.imagePath,
    required this.title,
    required this.description,
    this.showSwipeHint = false,
  });

  final String imagePath;
  final String title;
  final String description;
  final bool showSwipeHint;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(imagePath, fit: BoxFit.cover, alignment: Alignment.center),

        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.transparent,
                Colors.black.withValues(alpha: 0.25),
                Colors.black.withValues(alpha: 0.88),
                Colors.black.withValues(alpha: 0.96),
              ],
              stops: const [0.0, 0.35, 0.55, 0.78, 1.0],
            ),
          ),
        ),

        SafeArea(
          child: Stack(
            children: [
              if (showSwipeHint)
                Positioned(
                  left: 12.w,
                  bottom: 400.h,
                  child: const _SwipeHint(),
                ),

              Positioned(
                left: 28.w,
                right: 28.w,
                bottom: 150.h,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      title,
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        fontFamily: 'CairoBold',
                        fontSize: 22.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      description,
                      textAlign: TextAlign.start,
                      style: TextStyle(
                        fontFamily: 'CairoSemiBold',
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        height: 1.7,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SwipeHint extends StatefulWidget {
  const _SwipeHint();

  @override
  State<_SwipeHint> createState() => _SwipeHintState();
}

class _SwipeHintState extends State<_SwipeHint>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    )..repeat(reverse: true);

    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: ExcludeSemantics(
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(6 * _animation.value, 0),
              child: Opacity(
                opacity: 0.60 + (0.25 * _animation.value),
                child: child,
              ),
            );
          },
          child: SizedBox(
            width: 60.w,
            height: 38.h,
            child: Stack(
              children: [
                for (int i = 0; i < 3; i++)
                  Positioned(
                    left: i * 14.w,
                    child: Icon(
                      Icons.chevron_right_rounded,
                      color: Colors.white,
                      size: 34.sp,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
