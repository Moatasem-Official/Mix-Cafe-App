import 'package:flutter/material.dart';
import 'package:mix_cafe_app/constants/app_colors.dart';

class CustomAllowOfferOrdering extends StatelessWidget {
  const CustomAllowOfferOrdering({
    super.key,
    required this.isAllowed,
    required this.onChanged,
  });

  final bool isAllowed;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Text(
            'Allow Offer To Be Ordered',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const Spacer(),
          Switch(
            value: isAllowed,
            activeColor: Colors.white,
            inactiveTrackColor: Colors.grey.shade300,
            inactiveThumbColor: Colors.grey,
            activeTrackColor: AppColors.kPrimary,
            onChanged: (val) {
              onChanged!(val);
            },
          ),
        ],
      ),
    );
  }
}
