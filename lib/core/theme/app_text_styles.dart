import 'package:flutter/material.dart';
import 'app_colors.dart';
import '../constants/app_font_sizes.dart';

class AppTextStyles {
  static const TextStyle brandName = TextStyle(
    fontSize: AppFontSizes.brandNameLarge,
    fontWeight: FontWeight.w400,
    color: AppColors.white,
    letterSpacing: 1,
  );

  static const TextStyle brandNameSmall = TextStyle(
    fontSize: AppFontSizes.brandNameSmall,
    fontWeight: FontWeight.w400,
    color: AppColors.white,
    letterSpacing: 1,
  );

  static const TextStyle brandTitle = TextStyle(
    fontSize: AppFontSizes.brandTitleLarge,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
    letterSpacing: 2,
  );

  static const TextStyle brandTitleSmall = TextStyle(
    fontSize: AppFontSizes.brandTitleSmall,
    fontWeight: FontWeight.bold,
    color: AppColors.white,
    letterSpacing: 2,
  );

  static const TextStyle featureTitle = TextStyle(
    fontSize: AppFontSizes.featureTitle,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  static const TextStyle featureDescription = TextStyle(
    fontSize: AppFontSizes.featureDescription,
    color: AppColors.white,
    height: 1.3,
  );

  static const TextStyle buttonText = TextStyle(
    fontSize: AppFontSizes.buttonText,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  static const TextStyle giftCardTitle = TextStyle(
    fontSize: AppFontSizes.giftCardTitle,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  static const TextStyle giftCardDescription = TextStyle(
    fontSize: AppFontSizes.giftCardDescription,
    color: AppColors.white,
  );
}
