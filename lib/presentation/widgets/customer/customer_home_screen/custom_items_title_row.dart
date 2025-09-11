import 'package:flutter/material.dart';
import 'package:mix_cafe_app/constants/app_colors.dart';

class CustomItemsTitleRow extends StatelessWidget {
  const CustomItemsTitleRow({
    super.key,
    required this.title,
    required this.onTap,
    required this.numberOfProducts,
  });

  final String title;
  final Function()? onTap;
  final int numberOfProducts;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 16, bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.kPrimary,
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 16),
            child: GestureDetector(
              onTap: onTap,
              child: numberOfProducts > 5
                  ? Row(
                      children: [
                        const Text(
                          'See All',
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.kSeeAllTextColor,
                          ),
                        ),
                        const Icon(
                          Icons.arrow_forward_ios,
                          color: AppColors.kSeeAllTextColor,
                          size: 18,
                        ),
                      ],
                    )
                  : const Text(''),
            ),
          ),
        ],
      ),
    );
  }
}
