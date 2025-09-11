import 'package:flutter/material.dart';
import 'package:mix_cafe_app/constants/app_colors.dart';

class CustomAccountNotificationsRowItem extends StatelessWidget {
  const CustomAccountNotificationsRowItem({
    super.key,
    required this.title,
    required this.onChanged,
    required this.notificationsEnabled,
  });

  final String title;
  final bool notificationsEnabled;
  final ValueChanged<bool> onChanged;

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
                Icons.notifications_rounded,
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
        Switch(
          value: notificationsEnabled,
          onChanged: onChanged,
          activeColor: AppColors.profileRowItemColor,
          inactiveThumbColor: AppColors.grey,
          inactiveTrackColor: AppColors.grey300,
        ),
      ],
    );
  }
}
