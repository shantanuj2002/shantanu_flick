import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class GradientBackgroundContainer extends StatelessWidget {
  final Widget child;

  const GradientBackgroundContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: AppColors.backgroundGradient,
          stops: AppColors.backgroundStops,
        ),
      ),
      child: child,
    );
  }
}
