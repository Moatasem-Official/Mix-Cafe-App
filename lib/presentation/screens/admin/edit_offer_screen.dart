import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mix_cafe_app/bussines_logic/cubits/admin/offers_screen/cubit/offers_screen_cubit.dart';
import 'package:mix_cafe_app/constants/app_colors.dart';
import 'package:mix_cafe_app/data/helpers/custom_snack_bar.dart';
import 'package:mix_cafe_app/data/helpers/when_loading_widget.dart';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:mix_cafe_app/presentation/widgets/admin/Add_Offer_Screen/custom_allow_offer_ordering.dart';
import '../../../data/helpers/image_helper.dart';
import '../../../data/model/offer_model.dart';
import '../../widgets/admin/Edit_Offer_Screen/custom_end_date_list_tile.dart';
import '../../widgets/admin/Edit_Offer_Screen/custom_image_preview.dart';
import '../../widgets/admin/Edit_Offer_Screen/custom_save_button.dart';
import '../../widgets/admin/Edit_Offer_Screen/custom_text_form_field.dart';

class EditOfferForm extends StatefulWidget {
  const EditOfferForm({super.key, required this.offer});
  final Offer offer;

  @override
  State<EditOfferForm> createState() => _EditOfferFormState();
}

class _EditOfferFormState extends State<EditOfferForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descController;
  late DateTime _selectedDate;
  final Color mainColor = const Color.fromARGB(255, 165, 101, 56);

  File? _image;

  @override
  void initState() {
    _titleController = TextEditingController(text: widget.offer.title);
    _descController = TextEditingController(text: widget.offer.description);
    _selectedDate = widget.offer.endDate;
    super.initState();
  }

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BlocListener<OffersScreenCubit, OffersScreenState>(
          listener: (context, state) {
            if (state is UpdateOfferSuccess) {
              setState(() {
                isLoading = false;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                CustomSnackBar(
                  message: state.message,
                  title: 'Success',
                  contentType: ContentType.success,
                ),
              );
              Navigator.of(context).pop();
            } else if (state is UpdateOfferError) {
              setState(() {
                isLoading = false;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                CustomSnackBar(
                  message: state.message,
                  title: 'Error',
                  contentType: ContentType.failure,
                ),
              );
            } else if (state is UpdateOfferLoading) {
              setState(() {
                isLoading = true;
              });
            }
          },
          child: Scaffold(
            appBar: AppBar(
              title: const Text(
                'Edit Offer',
                style: TextStyle(
                  color: AppColors.kPrimary,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              centerTitle: true,
              automaticallyImplyLeading: false,
              leading: IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: AppColors.kPrimary,
                ),
                onPressed: () => Navigator.of(context).pop(),
              ),
              backgroundColor: AppColors.white,
            ),
            body: Padding(
              padding: const EdgeInsetsDirectional.all(20),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    // صورة العرض
                    CustomImagePreview(image: _image, offer: widget.offer),
                    const SizedBox(height: 10),
                    TextButton.icon(
                      onPressed: () async {
                        final image = await ImageHelper.pickFromGallery();
                        setState(() {
                          _image = image;
                        });
                      },
                      icon: Icon(Icons.image, color: mainColor),
                      label: Text(
                        'Change Image',
                        style: TextStyle(color: mainColor),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // عنوان العرض
                    CustomTextFormField(
                      labelText: 'Offer Title',
                      titleController: _titleController,
                      validator: (val) =>
                          val!.isEmpty ? 'Enter Offer Title' : null,
                    ),
                    const SizedBox(height: 16),

                    // وصف العرض
                    CustomTextFormField(
                      labelText: 'Offer Description',
                      titleController: _descController,
                      validator: (val) =>
                          val!.isEmpty ? 'Enter Offer Description' : null,
                    ),
                    const SizedBox(height: 16),

                    // التاريخ
                    CustomEndDateListTile(
                      selectedDate: _selectedDate,
                      updateSelectedDate: (selectedDate) {
                        setState(() {
                          _selectedDate = selectedDate;
                        });
                      },
                    ),

                    const SizedBox(height: 16),
                    CustomAllowOfferOrdering(
                      isAllowed: widget.offer.isAllowedToOrder,
                      onChanged: (val) {
                        setState(() {
                          widget.offer.isAllowedToOrder = val;
                        });
                      },
                    ),
                    const SizedBox(height: 16),

                    const SizedBox(height: 24),

                    CustomSaveButton(
                      titleController: _titleController,
                      descController: _descController,
                      selectedDate: _selectedDate,
                      image: _image,
                      formKey: _formKey,
                      selectedOffer: widget.offer,
                    ),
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
