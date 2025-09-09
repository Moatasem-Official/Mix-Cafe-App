import 'package:flutter/material.dart';
import 'package:mix_cafe_app/constants/app_colors.dart';

class CustomAccountLanguageRowItem extends StatelessWidget {
  const CustomAccountLanguageRowItem({
    super.key,
    required this.title,
    required this.selectedLanguage,
    required this.index,
    required this.onArabicTap,
    required this.onEnglishTap,
  });

  final String title;
  final String selectedLanguage;
  final int index;
  final VoidCallback onArabicTap;
  final VoidCallback onEnglishTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: AppColors.profileRowItemContainerColor,
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              child: Icon(
                Icons.translate_rounded,
                color: AppColors.profileRowItemColor,
              ),
            ),
            const SizedBox(width: 16),
            Text(
              title,
              style: TextStyle(
                color: AppColors.kBlack,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const Spacer(),
        Row(
          children: [
            GestureDetector(
              onTap: onEnglishTap,
              child: Container(
                padding: const EdgeInsetsDirectional.all(4),
                decoration: BoxDecoration(
                  color: selectedLanguage == 'en'
                      ? AppColors.brownGold
                      : AppColors.white,
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                child: Text(
                  'English',
                  style: TextStyle(
                    color: selectedLanguage == 'en'
                        ? AppColors.white
                        : AppColors.grey,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            GestureDetector(
              onTap: onArabicTap,
              child: Container(
                padding: const EdgeInsetsDirectional.all(4),
                decoration: BoxDecoration(
                  color: selectedLanguage == 'ar'
                      ? AppColors.brownGold
                      : AppColors.white,
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                child: Text(
                  'العربية',
                  style: TextStyle(
                    color: selectedLanguage == 'ar'
                        ? AppColors.white
                        : AppColors.grey,
                    fontSize: 16,
                    fontFamily: 'Cairo',
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
