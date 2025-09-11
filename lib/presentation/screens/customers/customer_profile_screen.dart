import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mix_cafe_app/bussines_logic/cubits/customer/profile_screen/cubit/profile_cubit.dart';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:mix_cafe_app/constants/app_colors.dart';
import 'package:mix_cafe_app/data/helpers/custom_snack_bar.dart';
import 'package:mix_cafe_app/data/helpers/when_loading_widget.dart';
import 'package:mix_cafe_app/presentation/widgets/customer/customer_profile_screen/customer_log_out_widget.dart';
import '../../../data/helpers/image_helper.dart';
import '../../../data/model/user_model.dart';
import '../../../data/services/auth/auth_service.dart';
import '../../../data/services/cloudinary/cloudinary_services.dart';
import '../../../data/services/firestore/firestore_services.dart';
import '../../widgets/customer/customer_profile_screen/custom_screen_center_section.dart';
import '../../widgets/customer/customer_profile_screen/custom_screen_lower_section.dart';
import '../../widgets/customer/customer_profile_screen/custom_screen_upper_section.dart';
import '../../widgets/customer/customer_profile_screen/custom_account_support_row_item.dart';

class CustomerProfileScreen extends StatefulWidget {
  const CustomerProfileScreen({super.key});

  @override
  State<CustomerProfileScreen> createState() => _CustomerProfileScreenState();
}

class _CustomerProfileScreenState extends State<CustomerProfileScreen> {
  final FirestoreServices _firestoreServices = FirestoreServices();
  final TextEditingController _updateAddressController =
      TextEditingController();
  String selectedLanguage = 'en';
  int index = 0;
  String name = '';
  String email = '';
  String imageUrl = '';
  String address = '';
  bool _notificationsEnabled = false;

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  Future<void> loadUserData() async {
    final user = AuthService().currentUser;
    if (user == null) return; // المستخدم لسه مش داخل أو سجل خروج

    final userInfo = await _firestoreServices.getUserInfo(user.uid);

    if (!mounted) return;
    setState(() {
      name = userInfo.name ?? '';
      email = userInfo.email ?? '';
      imageUrl = userInfo.imageUrl ?? '';
      address = userInfo.address ?? '';
      _notificationsEnabled = userInfo.isNotificationsEnabled ?? false;
    });
  }

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BlocListener<ProfileCubit, ProfileState>(
          listener: (context, state) {
            if (state is ProfileSignOutLoading) {
              setState(() {
                isLoading = true;
              });
            } else if (state is ProfileSignOutSuccess) {
              setState(() => isLoading = false);

              ScaffoldMessenger.of(context).showSnackBar(
                CustomSnackBar(
                  message: state.message,
                  title: 'Success',
                  contentType: ContentType.success,
                ),
              );

              Future.delayed(const Duration(seconds: 1), () {
                if (mounted) {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/customerLogin',
                    (route) => false,
                  );
                }
              });
            } else if (state is ProfileSignOutError) {
              setState(() {
                isLoading = false;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                CustomSnackBar(
                  message: state.error,
                  title: 'Error',
                  contentType: ContentType.failure,
                ),
              );
            }
          },
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              automaticallyImplyLeading: false,
              title: Text(
                'Profile',
                style: TextStyle(
                  color: Theme.of(context).primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              centerTitle: true,
              surfaceTintColor: AppColors.transparent,
            ),
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            body: SingleChildScrollView(
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 50),
                    CustomScreenUpperSection(
                      onEditNameTap: () async {
                        final TextEditingController nameController =
                            TextEditingController(text: name);
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Edit Name'),
                            content: Container(
                              padding: const EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                color: Theme.of(context).cardColor,
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color.fromARGB(255, 219, 181, 154),
                                    blurRadius: 2,
                                    offset: Offset(2, 2),
                                  ),
                                ],
                              ),
                              child: TextField(
                                controller: nameController,
                                decoration: const InputDecoration(
                                  hintText: 'Enter your name',
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: const Text('Cancel'),
                              ),
                              ElevatedButton(
                                onPressed: () async {
                                  if (nameController.text.trim().isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      CustomSnackBar(
                                        message:
                                            'Name Nannot Be Empty. Please Enter A Aalid Name.',
                                        title: 'Error',
                                        contentType: ContentType.failure,
                                      ),
                                    );
                                    return;
                                  }
                                  await _firestoreServices.updateUserInfo(
                                    userId: AuthService().currentUser!.uid,
                                    userModel: UserModel(
                                      name: nameController.text.trim(),
                                    ),
                                  );
                                  setState(() {
                                    name = nameController.text.trim();
                                  });
                                  Navigator.pop(context);
                                },
                                child: const Text('Save'),
                              ),
                            ],
                          ),
                        );
                      },
                      onTap: () async {
                        await ImageHelper.pickFromGallery().then((value) async {
                          final cloudinaryServices = CloudinaryServices();
                          final imagePath = await cloudinaryServices
                              .uploadImageToCloudinary(File(value!.path));
                          await _firestoreServices.updateUserInfo(
                            userId: AuthService().currentUser!.uid,
                            userModel: UserModel(imageUrl: imagePath),
                          );
                          setState(() {
                            imageUrl = imagePath!;
                          });
                        });
                      },
                      image: imageUrl,
                      name: name,
                      email: email,
                    ),
                    const SizedBox(height: 40),
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: 16,
                        end: 16,
                      ),
                      child: CustomScreenCenterSection(
                        address: address == '' ? 'No address Exists' : address,
                        index: 0,
                        selectedLanguage: selectedLanguage,
                        onArabicTap: () {
                          setState(() {
                            selectedLanguage = 'ar';
                            index = 1;
                          });
                        },
                        onEnglishTap: () {
                          setState(() {
                            selectedLanguage = 'en';
                            index = 0;
                          });
                        },
                        isNotificationOn: _notificationsEnabled,
                        onNotificationTap: () async {
                          setState(() {
                            _notificationsEnabled = !_notificationsEnabled;
                          });
                          await _firestoreServices.updateUserInfo(
                            userId: AuthService().currentUser!.uid,
                            userModel: UserModel(
                              isNotificationsEnabled: _notificationsEnabled,
                            ),
                          );
                        },
                        addressController: _updateAddressController,
                        onPress: () {
                          _firestoreServices.updateUserInfo(
                            userId: AuthService().currentUser!.uid,
                            userModel: UserModel(
                              address: _updateAddressController.text,
                            ),
                          );
                          setState(() {
                            address = _updateAddressController.text;
                          });
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: 16,
                        end: 16,
                      ),
                      child: CustomScreenLowerSection(),
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: 16,
                        end: 16,
                      ),
                      child: Container(
                        width: double.infinity,
                        height: 80,
                        decoration: BoxDecoration(
                          color: Theme.of(context).cardColor,
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                        child: InkWell(
                          onTap: () async {
                            final shouldProceed = await showDialog<bool>(
                              context: context,
                              builder: (context) => CustomerLogOutWidget(),
                            );
                            if (shouldProceed ?? false) {
                              if (mounted) {
                                context.read<ProfileCubit>().signOut();
                              }
                            }
                          },
                          child: Padding(
                            padding: const EdgeInsetsDirectional.only(
                              start: 16,
                              end: 16,
                            ),
                            child: CustomAccountSupportRowItem(
                              title: 'LOG OUT',
                              backgroundColor:
                                  AppColors.profileRowItemContainerColor,
                              iconColor: AppColors.profileItemIconBackground,
                              textColor: AppColors.profileItemIconBackground,
                              icon: Icons.logout_rounded,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    Text(
                      'Version 1.0.0',
                      style: TextStyle(color: AppColors.grey, fontSize: 14),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
        isLoading ? const WhenLoadingLogInWidget() : const SizedBox(),
      ],
    );
  }
}
