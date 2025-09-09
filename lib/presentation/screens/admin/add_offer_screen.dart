import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mix_cafe_app/constants/app_colors.dart';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:mix_cafe_app/data/helpers/custom_snack_bar.dart';
import 'package:mix_cafe_app/data/helpers/when_loading_widget.dart';
import 'package:mix_cafe_app/presentation/widgets/admin/Add_Offer_Screen/custom_allow_offer_ordering.dart';
import '../../../bussines_logic/cubits/admin/offers_screen/cubit/offers_screen_cubit.dart';
import '../../../data/model/offer_model.dart';
import '../../../data/services/cloudinary/cloudinary_services.dart';
import '../../widgets/admin/Add_Offer_Screen/custom_add_offer_button.dart';
import '../../widgets/admin/Add_Offer_Screen/custom_build_image_picker.dart';
import '../../widgets/admin/Add_Offer_Screen/custom_build_section.dart';
import '../../widgets/admin/Add_Offer_Screen/helper_functions.dart';
import '../../widgets/admin/Add_Offer_Screen/main_offer_details_section.dart';
import '../../widgets/admin/Add_Offer_Screen/offer_start_end_date_time_section.dart';

class AdminAddOfferScreen extends StatefulWidget {
  const AdminAddOfferScreen({super.key});

  @override
  State<AdminAddOfferScreen> createState() => _AdminAddOfferScreenState();
}

// Add SingleTickerProviderStateMixin for animation
class _AdminAddOfferScreenState extends State<AdminAddOfferScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _discountController = TextEditingController();

  // State variables
  DateTime? _startDate;
  DateTime? _endDate;
  File? _offerImage;
  bool _isAllowedToOrder = false;

  // Animation
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _discountController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BlocListener<OffersScreenCubit, OffersScreenState>(
          listener: (context, state) {
            if (state is AddOfferLoading) {
              setState(() {
                isLoading = true;
              });
            } else {
              setState(() {
                isLoading = false;
              });
            }

            if (state is AddOfferSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                CustomSnackBar(
                  message: state.message,
                  title: 'Success',
                  contentType: ContentType.success,
                ),
              );
              Navigator.of(context).pop();
            } else if (state is AddOfferError) {
              ScaffoldMessenger.of(context).showSnackBar(
                CustomSnackBar(
                  message: state.message,
                  title: 'Error',
                  contentType: ContentType.failure,
                ),
              );
            }
          },
          child: Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              title: const Text(
                'Add New Offer',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Color.fromARGB(255, 165, 101, 56),
                  letterSpacing: 1.1,
                ),
              ),
              automaticallyImplyLeading: false,
              leading: IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Color.fromARGB(255, 165, 101, 56),
                ),
                onPressed: () => Navigator.of(context).pop(),
              ),
              centerTitle: true,
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.transparent,
              iconTheme: const IconThemeData(color: Colors.white),
            ),
            body: FadeTransition(
              opacity: _fadeAnimation,
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  padding: const EdgeInsetsDirectional.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      MainOfferDetailsSection(
                        titleController: _titleController,
                        descriptionController: _descriptionController,
                      ),
                      const SizedBox(height: 20),
                      OfferStartEndDateTimeSection(
                        startDate: _startDate,
                        endDate: _endDate,
                        onEndDateSelected: (date) => setState(() {
                          _endDate = date;
                        }),
                        onStartDateSelected: (date) => setState(() {
                          _startDate = date;
                        }),
                      ),
                      const SizedBox(height: 20),
                      CustomAllowOfferOrdering(
                        isAllowed: _isAllowedToOrder,
                        onChanged: (val) {
                          setState(() {
                            _isAllowedToOrder = val;
                          });
                        },
                      ),
                      const SizedBox(height: 20),
                      CustomBuildSection(
                        title: 'Offer Image',
                        icon: Icons.image,
                        child: CustomBuildImagePicker(
                          offerImage: _offerImage,
                          onImagePicked: (image) => setState(() {
                            _offerImage = image;
                          }),
                        ),
                      ),
                      const SizedBox(height: 30),
                      Builder(
                        builder: (context) => CustomAddOfferButton(
                          onAddOffer: () async {
                            final isValid = await HelperFunctions.submitOffer(
                              context,
                              _formKey,
                              _startDate,
                              _endDate,
                              _offerImage,
                            );

                            if (!isValid) return;

                            final cloudinary = CloudinaryServices();

                            final imageUrl = await cloudinary
                                .uploadImageToCloudinary(_offerImage!);

                            if (imageUrl == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Failed To Upload Image'),
                                ),
                              );
                              return;
                            }

                            final offer = Offer(
                              id: '',
                              title: _titleController.text.trim(),
                              description: _descriptionController.text.trim(),
                              startDate: _startDate!,
                              endDate: _endDate!,
                              imageUrl: imageUrl,
                              isAllowedToOrder: _isAllowedToOrder,
                            );

                            await context.read<OffersScreenCubit>().addOffer(
                              offer: offer,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        isLoading ? WhenLoadingLogInWidget() : const SizedBox.shrink(),
      ],
    );
  }
}
