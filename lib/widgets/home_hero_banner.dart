import 'package:flutter/material.dart';
import 'package:mobile_layout/style/app_colors.dart';

class HomeHeroBanner extends StatelessWidget {
  const HomeHeroBanner({super.key, this.imagePath = 'assets/images/bird.jpg'});

  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColors.authGradient,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(imagePath, fit: BoxFit.contain),
        ),
      ),
    );
  }
}
