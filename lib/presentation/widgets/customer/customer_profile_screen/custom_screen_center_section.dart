import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mix_cafe_app/bussines_logic/cubits/theme/theme_cubit.dart';
import 'package:mix_cafe_app/constants/app_colors.dart';
import 'package:mix_cafe_app/data/helpers/app_helper_functions.dart';
import 'package:mix_cafe_app/presentation/widgets/customer/customer_profile_screen/custom_account_theme_app_row_item.dart';
import 'custom_account_addresses_row_item.dart';
import 'custom_account_language_row_item.dart';
import 'custom_account_notifications_row_item.dart';

class CustomScreenCenterSection extends StatefulWidget {
  const CustomScreenCenterSection({
    super.key,
    required this.address,
    required this.selectedLanguage,
    required this.index,
    required this.onArabicTap,
    required this.onEnglishTap,
    required this.onNotificationTap,
    required this.isNotificationOn,
    required this.onPress,
    required this.addressController,
  });

  final String address;
  final String selectedLanguage;
  final bool isNotificationOn;
  final int index;
  final TextEditingController addressController;
  final VoidCallback onArabicTap;
  final VoidCallback onEnglishTap;
  final VoidCallback onNotificationTap;
  final Function() onPress;

  @override
  State<CustomScreenCenterSection> createState() =>
      _CustomScreenCenterSectionState();
}

class _CustomScreenCenterSectionState extends State<CustomScreenCenterSection> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Text(
              'Account',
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
                  onTap: () {
                    widget.addressController.text = widget.address;
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text(
                          'Saved Addresses',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        content: SizedBox(
                          width: double.maxFinite,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              TextField(
                                controller: widget.addressController,
                                style: TextStyle(
                                  fontFamily:
                                      AppHelperFunctions.isArabic(
                                        widget.addressController.text ?? '',
                                      )
                                      ? 'Cairo'
                                      : 'Montserrat',
                                ),
                                decoration: InputDecoration(
                                  hintText: 'Enter address',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20),
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  onPressed: widget.onPress,
                                  child: const Text('Save'),
                                ),
                              ),
                            ],
                          ),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: 16,
                      top: 16,
                      end: 8,
                    ),
                    child: CustomAccountAddressesRowItem(
                      title: 'Saved Addresses',
                      subtitle: widget.address,
                    ),
                  ),
                ),

                const SizedBox(height: 16),
                Divider(color: AppColors.profileDividerColor, height: .5),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 16, end: 8),
                  child: CustomAccountLanguageRowItem(
                    title: 'Language',
                    selectedLanguage: widget.selectedLanguage,
                    index: widget.index,
                    onArabicTap: widget.onArabicTap,
                    onEnglishTap: widget.onEnglishTap,
                  ),
                ),
                const SizedBox(height: 16),
                Divider(color: AppColors.profileDividerColor, height: .5),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      isScrollControlled: true,
                      isDismissible: true,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      context: context,
                      builder: (context) {
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ListTile(
                              title: Row(
                                children: [
                                  Icon(
                                    Icons.light_mode,
                                    color: AppColors.profileRowItemColor,
                                  ),
                                  const SizedBox(width: 16),
                                  const Text(
                                    'Light',
                                    style: TextStyle(color: AppColors.kBlack),
                                  ),
                                ],
                              ),
                              onTap: () {
                                Navigator.pop(context);
                                context.read<ThemeCubit>().setTheme(
                                  ThemeMode.light,
                                );
                              },
                            ),
                            ListTile(
                              title: Row(
                                children: [
                                  Icon(
                                    Icons.dark_mode,
                                    color: AppColors.profileRowItemColor,
                                  ),
                                  const SizedBox(width: 16),
                                  const Text(
                                    'Dark',
                                    style: TextStyle(color: AppColors.kBlack),
                                  ),
                                ],
                              ),
                              onTap: () {
                                Navigator.pop(context);
                                context.read<ThemeCubit>().setTheme(
                                  ThemeMode.dark,
                                );
                              },
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: 16,
                      end: 16,
                    ),
                    child: CustomAccountThemeAppRowItem(
                      title: 'Theme',
                      index:
                          context.watch<ThemeCubit>().state == ThemeMode.light
                          ? 0
                          : 1,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Divider(color: AppColors.profileDividerColor, height: .5),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                    start: 16,
                    end: 16,
                    bottom: 16,
                  ),
                  child: CustomAccountNotificationsRowItem(
                    title: 'Notifications',
                    notificationsEnabled: widget.isNotificationOn,
                    onChanged: (value) {
                      widget.onNotificationTap();
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
