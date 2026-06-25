import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with TickerProviderStateMixin {
  late final AnimationController _mainCtrl;
  late final AnimationController _rotateCtrl;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();

    _rotateCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat();

    _mainCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );

    _opacity = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 0.0, end: 1.0)
            .chain(CurveTween(curve: Curves.easeIn)),
        weight: 16,
      ),
      TweenSequenceItem(
        tween: ConstantTween(1.0),
        weight: 68,
      ),
      TweenSequenceItem(
        tween: Tween(begin: 1.0, end: 0.0)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 16,
      ),
    ]).animate(_mainCtrl);

    _mainCtrl.forward().then((_) {
      if (mounted) context.go('/');
    });
  }

  @override
  void dispose() {
    _mainCtrl.dispose();
    _rotateCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: AnimatedBuilder(
        animation: _opacity,
        builder: (_, child) => Opacity(opacity: _opacity.value, child: child),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RotationTransition(
                turns: _rotateCtrl,
                child: const Icon(
                  Icons.restaurant_outlined,
                  size: 64,
                  color: AppColors.accent,
                ),
              ),
              const SizedBox(height: 28),
              Text(
                'La Cucina',
                style: AppFonts.playfairSC(
                  fontSize: 52,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryForeground,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'МИСТЕЦТВО КУХНІ',
                style: AppFonts.lato(
                  fontSize: 12,
                  letterSpacing: 4,
                  fontWeight: FontWeight.w300,
                  color: AppColors.primaryForeground.withValues(alpha: 0.55),
                ),
              ),
              const SizedBox(height: 56),
              SizedBox(
                width: 32,
                height: 32,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.accent,
                  backgroundColor:
                      AppColors.primaryForeground.withValues(alpha: 0.2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
