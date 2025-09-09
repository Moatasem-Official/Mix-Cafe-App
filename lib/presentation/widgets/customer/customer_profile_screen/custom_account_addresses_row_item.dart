import 'package:flutter/material.dart';
import 'package:mix_cafe_app/constants/app_colors.dart';
import 'package:mix_cafe_app/data/helpers/app_helper_functions.dart';

class CustomAccountAddressesRowItem extends StatelessWidget {
  const CustomAccountAddressesRowItem({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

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
                Icons.location_on_rounded,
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
                  subtitle,
                  maxLines: 1,
                  style: TextStyle(
                    color: AppColors.grey,
                    fontSize: 16,
                    overflow: TextOverflow.ellipsis,
                    fontFamily: AppHelperFunctions.isArabic(subtitle ?? '')
                        ? 'Cairo'
                        : 'Montserrat',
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
