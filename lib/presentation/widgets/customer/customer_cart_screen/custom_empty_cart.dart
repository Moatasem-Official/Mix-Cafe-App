import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:mix_cafe_app/constants/app_colors.dart';

class CustomEmptyCart extends StatelessWidget {
  const CustomEmptyCart({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            'assets/animations/shopping cart.json',
            height: 200,
            width: 200,
          ),
          const SizedBox(height: 32),
          const Text(
            'Your Cart Is Empty.',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.kPrimary,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Fill It With Your Favorite Items!',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: AppColors.grey),
          ),
        ],
      ),
    );
  }
}
