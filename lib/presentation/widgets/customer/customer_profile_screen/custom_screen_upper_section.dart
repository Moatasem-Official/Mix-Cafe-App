import 'package:flutter/material.dart';
import 'package:mix_cafe_app/constants/app_colors.dart';
import '../../../../constants/app_assets.dart';
import 'package:lottie/lottie.dart';

class CustomScreenUpperSection extends StatelessWidget {
  const CustomScreenUpperSection({
    super.key,
    required this.name,
    required this.email,
    required this.image,
    required this.onTap,
    required this.onEditNameTap,
  });

  final String name;
  final String email;
  final String image;
  final Function() onTap;
  final Function() onEditNameTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return SizedBox(
      child: Padding(
        padding: const EdgeInsetsDirectional.only(start: 16, end: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(shape: BoxShape.circle),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: image.isNotEmpty
                        ? Stack(
                            alignment: Alignment.center,
                            children: [
                              Lottie.asset(
                                'assets/animations/profile persons.json',
                                width: 160,
                                height: 160,
                                fit: BoxFit.cover,
                              ),
                              Image.network(
                                image,
                                width: 160,
                                height: 160,
                                fit: BoxFit.cover,
                              ),
                            ],
                          )
                        : Image.asset(
                            Assets.mixCafeCustomerImage,
                            width: 160,
                            height: 160,
                            fit: BoxFit.cover,
                          ),
                  ),
                ),

                Positioned(
                  bottom: 5,
                  right: 5,
                  child: GestureDetector(
                    onTap: onTap,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.kPrimary,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: theme.scaffoldBackgroundColor,
                          width: 3,
                        ),
                      ),
                      child: Icon(Icons.edit, color: AppColors.white, size: 18),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: onEditNameTap,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColors.kPrimary.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.edit_rounded,
                      color: AppColors.kPrimary,
                      size: 20,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  name,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.2,
                    color: theme.primaryColor,
                    fontSize: 18,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              email,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: isDarkMode ? AppColors.grey300 : AppColors.grey600,
                letterSpacing: 0.1,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: AppColors.profileAccountTypeColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Customer',
                style: TextStyle(color: AppColors.profileAccountTypeTextColor),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
