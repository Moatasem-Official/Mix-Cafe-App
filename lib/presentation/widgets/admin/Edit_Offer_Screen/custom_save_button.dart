import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../bussines_logic/cubits/admin/offers_screen/cubit/offers_screen_cubit.dart';
import '../../../../data/model/offer_model.dart';
import '../../../../data/services/cloudinary/cloudinary_services.dart';
import 'helper_functions.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CustomSaveButton extends StatelessWidget {
  const CustomSaveButton({
    super.key,
    required this.formKey,
    required this.titleController,
    required this.descController,
    required this.selectedDate,
    this.image,
    required this.selectedOffer,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController titleController;
  final TextEditingController descController;
  final DateTime selectedDate;
  final File? image;
  final Offer selectedOffer;

  @override
  Widget build(BuildContext context) {
    final mainColor = const Color.fromARGB(255, 165, 101, 56);

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: mainColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsetsDirectional.symmetric(vertical: 14),
      ),
      onPressed: () async {
        if (!HelperFunctions.saveForm(formKey)) return;

        // ✅ Map بس الحقول اللي اتغيرت
        final Map<String, dynamic> updatedData = {};

        // ✅ العنوان
        if (titleController.text.trim().isNotEmpty &&
            titleController.text.trim() != selectedOffer.title) {
          updatedData['title'] = titleController.text.trim();
        }

        // ✅ الوصف
        if (descController.text.trim().isNotEmpty &&
            descController.text.trim() != selectedOffer.description) {
          updatedData['description'] = descController.text.trim();
        }

        // ✅ التاريخ
        if (selectedDate != selectedOffer.endDate) {
          updatedData['endDate'] = Timestamp.fromDate(selectedDate);
        }

        // ✅ حالة السماح بالطلب
        updatedData['isAllowedToOrder'] = selectedOffer.isAllowedToOrder;

        // ✅ الصورة
        String? imageUrl;
        if (image != null) {
          final cloudinaryServices = CloudinaryServices();
          imageUrl = await cloudinaryServices.uploadImageToCloudinary(image!);

          if (imageUrl == null) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Failed To Upload Image')),
            );
            return;
          }
          updatedData['imageUrl'] = imageUrl;
        }

        // 🔴 لو مفيش أي تغيير
        if (updatedData.isEmpty) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('No changes to save')));
          return;
        }

        // ✅ ابعت التغييرات
        context.read<OffersScreenCubit>().updateOffer(
          selectedOffer.id,
          updatedData,
        );
      },
      child: const Text(
        'Save Changes',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}
