import 'package:flutter/material.dart';
import '../../core/constants/app_assets.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/theme/app_text_styles.dart';

class BrandLogo extends StatelessWidget {
  final double size;
  final bool isLarge;

  const BrandLogo({
    super.key,
    required this.size,
    this.isLarge = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          AppAssets.walletIcon,
          width: size,
          height: size,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: AppDimensions.spacingTiny),
        Text(
          'blinkit',
          style: isLarge ? AppTextStyles.brandName : AppTextStyles.brandNameSmall,
        ),
        const SizedBox(height: AppDimensions.spacingXSmall),
        Text(
          'MONEY',
          style: isLarge ? AppTextStyles.brandTitle : AppTextStyles.brandTitleSmall,
        ),
      ],
    );
  }
}
