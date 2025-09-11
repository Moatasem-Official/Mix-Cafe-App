import 'package:flutter/material.dart';
import 'package:mix_cafe_app/constants/app_colors.dart';

class CustomAccountThemeAppRowItem extends StatelessWidget {
  const CustomAccountThemeAppRowItem({
    super.key,
    required this.title,
    required this.index,
  });

  final String title;
  final int index;

  @override
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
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
                index == 0
                    ? Icons.dark_mode_rounded
                    : index == 1
                    ? Icons.light_mode_rounded
                    : Icons.brightness_6_rounded,
                color: AppColors.profileRowItemColor,
              ),
            ),
            const SizedBox(width: 16),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: AppColors.kBlack,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  index == 0
                      ? 'Light'
                      : index == 1
                      ? 'Dark'
                      : 'No Theme',
                  maxLines: 1,
                  style: TextStyle(
                    color: AppColors.grey,
                    fontSize: 16,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
        const Spacer(),
        const Icon(Icons.arrow_forward_ios_rounded, color: AppColors.grey),
      ],
    );
  }
}
