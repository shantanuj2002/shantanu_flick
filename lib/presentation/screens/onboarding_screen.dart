import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_font_sizes.dart';
import '../widgets/feature_card.dart';
import '../widgets/gradient_background_container.dart';
import '../widgets/brand_logo.dart';
import 'splash_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _logoController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _logoSlideAnimation;
  bool _showFirstCard = false;
  bool _showSecondCard = false;
  bool _showThirdCard = false;
  bool _showButtons = false;

  @override
  void initState() {
    super.initState();
    
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _logoController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _logoSlideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Curves.easeOut,
    ));

    _logoController.forward();
    _startAnimationSequence();
  }

  void _startAnimationSequence() async {
    await Future.delayed(const Duration(milliseconds: 600));
    await Future.delayed(const Duration(milliseconds: 200));
    if (mounted) setState(() => _showFirstCard = true);
    
    await Future.delayed(const Duration(milliseconds: 400));
    if (mounted) setState(() => _showSecondCard = true);
    
    await Future.delayed(const Duration(milliseconds: 400));
    if (mounted) setState(() => _showThirdCard = true);
    
    await Future.delayed(const Duration(milliseconds: 400));
    if (mounted) {
      setState(() => _showButtons = true);
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _logoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackgroundContainer(
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: AppDimensions.paddingLarge),
                      _buildLogo(),
                      const SizedBox(height: AppDimensions.spacingXLarge),
                      _buildFeatureCards(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.paddingMedium),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildIconButton(Icons.arrow_back, () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const SplashScreen()),
            );
          }),
          _buildIconButton(Icons.settings_outlined, () {}),
        ],
      ),
    );
  }

  Widget _buildIconButton(IconData icon, VoidCallback onPressed) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white.withOpacity(0.15),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: Icon(icon, color: AppColors.white),
        onPressed: onPressed,
      ),
    );
  }

  Widget _buildLogo() {
    return SlideTransition(
      position: _logoSlideAnimation,
      child: const BrandLogo(
        size: AppDimensions.walletIconSmall,
        isLarge: false,
      ),
    );
  }

  Widget _buildFeatureCards() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingLarge),
      child: Column(
        children: [
          if (_showFirstCard)
            const FeatureCard(
              icon: '👆',
              title: 'Single tap payments',
              description: 'Enjoy seamless payments without the wait for OTPs',
              delay: 0,
            ),
          if (_showSecondCard) ...[
            const SizedBox(height: AppDimensions.spacingMedium),
            const FeatureCard(
              icon: '📱',
              title: 'Zero failures',
              description: 'Zero payment failures ensure you never miss an order',
              delay: 0,
            ),
          ],
          if (_showThirdCard) ...[
            const SizedBox(height: AppDimensions.spacingMedium),
            const FeatureCard(
              icon: '💰',
              title: 'Real-time refunds',
              description: 'No need to wait for refunds. Blinkit Money refunds are instant!',
              delay: 0,
            ),
          ],
          if (_showButtons) ...[
            const SizedBox(height: AppDimensions.spacingLarge),
            _buildButtons(),
          ],
          const SizedBox(height: AppDimensions.spacingXLarge),
        ],
      ),
    );
  }

  Widget _buildButtons() {
    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
          children: [
            _buildAddMoneyButton(),
            const SizedBox(height: AppDimensions.spacingMedium),
            _buildGiftCardTile(),
          ],
        ),
      ),
    );
  }

  Widget _buildAddMoneyButton() {
    return SizedBox(
      width: double.infinity,
      height: AppDimensions.buttonHeight,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryGreen,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
          ),
        ),
        child: Text('Add Money', style: AppTextStyles.buttonText),
      ),
    );
  }

  Widget _buildGiftCardTile() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.paddingMedium),
      decoration: BoxDecoration(
        color: AppColors.darkGray,
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusSmall),
      ),
      child: Row(
        children: [
          Container(
            width: AppDimensions.giftCardIconSize,
            height: AppDimensions.giftCardIconSize,
            decoration: BoxDecoration(
              color: AppColors.mediumGray,
              borderRadius: BorderRadius.circular(AppDimensions.borderRadiusXSmall),
            ),
            child: const Center(
              child: Text('🎁', style: TextStyle(fontSize: AppFontSizes.giftIcon)),
            ),
          ),
          const SizedBox(width: AppDimensions.spacingSmall),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Claim Gift Card', style: AppTextStyles.giftCardTitle),
                const SizedBox(height: 2),
                Text(
                  'Enter gift card details to claim your gift card',
                  style: AppTextStyles.giftCardDescription,
                ),
              ],
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios,
            color: AppColors.white,
            size: AppFontSizes.arrowIcon,
          ),
        ],
      ),
    );
  }
}
