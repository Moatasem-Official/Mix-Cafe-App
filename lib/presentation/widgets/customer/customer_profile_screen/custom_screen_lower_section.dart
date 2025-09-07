import 'package:flutter/material.dart';
import 'package:mix_cafe_app/constants/app_colors.dart';
import 'custom_account_support_row_item.dart';

class CustomScreenLowerSection extends StatelessWidget {
  const CustomScreenLowerSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Text(
              'Support',
              style: TextStyle(
                color: Theme.of(context).textTheme.bodyLarge!.color,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            child: Column(
              children: [
                GestureDetector(
                  onTap: () =>
                      Navigator.pushNamed(context, '/aboutMixCafeScreen'),
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: 16,
                      top: 16,
                      end: 8,
                    ),
                    child: CustomAccountSupportRowItem(
                      title: 'About Mix Cafe',
                      backgroundColor: AppColors.profileRowItemContainerColor,
                      iconColor: AppColors.brownGold,
                      textColor: AppColors.kBlack,
                      icon: Icons.info_outline_rounded,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Divider(color: AppColors.profileDividerColor, height: .5),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: () =>
                      Navigator.pushNamed(context, '/contactSupportScreen'),
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: 16,
                      end: 16,
                    ),
                    child: CustomAccountSupportRowItem(
                      title: 'Contact Support',
                      backgroundColor: AppColors.profileRowItemContainerColor,
                      iconColor: AppColors.brownGold,
                      textColor: AppColors.kBlack,
                      icon: Icons.support_agent_rounded,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
