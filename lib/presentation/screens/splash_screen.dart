import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'dart:math';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/theme/app_text_styles.dart';
import '../widgets/gradient_background_container.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _boxController;
  late AnimationController _textController;
  late Animation<double> _boxDropAnimation;
  late Animation<double> _boxRiseAnimation;
  late Animation<double> _textFadeAnimation;
  late ConfettiController _confettiControllerLeft;
  late ConfettiController _confettiControllerRight;
  
  bool _showText = false;

  @override
  void initState() {
    super.initState();
    
    _confettiControllerLeft = ConfettiController(duration: const Duration(milliseconds: 300));
    _confettiControllerRight = ConfettiController(duration: const Duration(milliseconds: 300));
    
    _boxController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _textController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _boxDropAnimation = Tween<double>(begin: -10.0, end: 10.0).animate(
      CurvedAnimation(
        parent: _boxController,
        curve: const Interval(0.0, 0.15, curve: Curves.easeOut),
      ),
    );

    _boxRiseAnimation = Tween<double>(begin: 10.0, end: -20.0).animate(
      CurvedAnimation(
        parent: _boxController,
        curve: const Interval(0.4, 0.6, curve: Curves.easeInOut),
      ),
    );

    _textFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _textController,
        curve: Curves.easeIn,
      ),
    );

    _startAnimation();
  }

  void _startAnimation() async {
    await Future.delayed(const Duration(milliseconds: 100));
    _boxController.forward();
    
    await Future.delayed(const Duration(milliseconds: 300));
    
    _confettiControllerLeft.play();
    _confettiControllerRight.play();
    
    await Future.delayed(const Duration(milliseconds: 500));
    
    if (mounted) {
      setState(() => _showText = true);
      _textController.forward();
    }
    
    await Future.delayed(const Duration(milliseconds: 2000));
    if (mounted) {
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              const OnboardingScreen(),
          transitionsBuilder:
              (context, animation, secondaryAnimation, child) {
            return child;
          },
          transitionDuration: Duration.zero,
        ),
      );
    }
  }

  @override
  void dispose() {
    _boxController.dispose();
    _textController.dispose();
    _confettiControllerLeft.dispose();
    _confettiControllerRight.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackgroundContainer(
        child: Stack(
          children: [
            _buildConfetti(Alignment.centerLeft, _confettiControllerLeft, -pi / 4),
            _buildConfetti(Alignment.centerRight, _confettiControllerRight, -3 * pi / 4),
            _buildCenterContent(),
          ],
        ),
      ),
    );
  }

  Widget _buildConfetti(Alignment alignment, ConfettiController controller, double direction) {
    return Align(
      alignment: alignment,
      child: ConfettiWidget(
        confettiController: controller,
        blastDirection: direction,
        maxBlastForce: 30,
        minBlastForce: 25,
        emissionFrequency: 0.4,
        numberOfParticles: 1,
        gravity: 0.03,
        particleDrag: 0.05,
        minimumSize: const Size(3, 3),
        maximumSize: const Size(6, 6),
        colors: const [
          Colors.red,
          Colors.blue,
          Colors.green,
          Colors.yellow,
        ],
      ),
    );
  }

  Widget _buildCenterContent() {
    return Center(
      child: AnimatedBuilder(
        animation: _boxController,
        builder: (context, child) {
          double offset = _boxController.value < 0.4
              ? _boxDropAnimation.value
              : _boxRiseAnimation.value;
          
          return Transform.translate(
            offset: Offset(0, offset),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  AppAssets.walletIcon,
                  width: AppDimensions.walletIconLarge,
                  height: AppDimensions.walletIconLarge,
                  fit: BoxFit.contain,
                ),
                if (_showText)
                  FadeTransition(
                    opacity: _textFadeAnimation,
                    child: Column(
                      children: [
                        const SizedBox(height: AppDimensions.spacingTiny),
                        Text('blinkit', style: AppTextStyles.brandName),
                        const SizedBox(height: AppDimensions.spacingXSmall),
                        Text('MONEY', style: AppTextStyles.brandTitle),
                      ],
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
