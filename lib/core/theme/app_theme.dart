import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static const String fontFamily = 'Inter';

  static ThemeData get theme {
    return ThemeData(
      scaffoldBackgroundColor: AppColors.darkGray,
      fontFamily: fontFamily,
      useMaterial3: true,
    );
  }
}
