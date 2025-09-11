import 'package:flutter/material.dart';
import 'package:mix_cafe_app/constants/app_colors.dart';

class CustomFilterRowItem extends StatelessWidget {
  const CustomFilterRowItem({
    super.key,
    required this.filterName,
    required this.filterIcon,
    this.filterId,
    this.isSelected = false,
    this.onTap,
  });

  final String filterName;
  final IconData filterIcon;
  final int? filterId;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 250),
        margin: const EdgeInsetsDirectional.only(end: 10),
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.kFilterSelectedContainerColor
              : AppColors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(filterIcon, color: AppColors.kFilterIconColor, size: 20),
            const SizedBox(width: 8),
            Text(
              filterName,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isSelected ? AppColors.white : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
