import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mix_cafe_app/constants/app_colors.dart';
import 'package:mix_cafe_app/data/helpers/custom_snack_bar.dart';
import '../../../data/model/offer_model.dart';
import '../../widgets/admin/Offers_Screen/offer_card/helper_functions.dart';
import '../../widgets/customer/customer_offers_screen/custom_offer_status_badge.dart';

class CustomerOfferDetailsScreen extends StatelessWidget {
  final Offer offer;
  const CustomerOfferDetailsScreen({super.key, required this.offer});

  @override
  Widget build(BuildContext context) {
    final startDate = DateFormat(
      'yyyy/MM/dd – hh:mm a',
    ).format(offer.startDate);
    final endDate = DateFormat('yyyy/MM/dd – hh:mm a').format(offer.endDate);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Offer Details',
          style: TextStyle(
            color: AppColors.kPrimary,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.white,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.kPrimary,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: ListView(
        children: [
          // ✅ صورة العرض
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(12)),
              child: Image.network(
                offer.imageUrl ?? '',
                height: 300,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Center(
                  child: Icon(Icons.image_not_supported, size: 60),
                ),
                loadingBuilder: (_, child, progress) => progress == null
                    ? child
                    : const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.kPrimary,
                        ),
                      ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsetsDirectional.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ✅ حالة العرض
                OfferStatusBadge(offer: offer),
                const SizedBox(height: 16),

                // ✅ عنوان العرض
                Text(
                  offer.title,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.kPrimary,
                  ),
                ),
                const SizedBox(height: 12),

                // ✅ وصف العرض
                Text(
                  offer.description,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.5,
                    color: AppColors.black87,
                  ),
                ),
                const SizedBox(height: 20),

                // ✅ التواريخ
                Container(
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.grey100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsetsDirectional.all(6),
                        decoration: BoxDecoration(
                          color: AppColors.grey300,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.calendar_today,
                          size: 18,
                          color: AppColors.black87,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            style: const TextStyle(fontSize: 15, height: 1.4),
                            children: [
                              const TextSpan(
                                text: 'From: ',
                                style: TextStyle(
                                  color: AppColors.grey,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              TextSpan(
                                text: '$startDate\n',
                                style: const TextStyle(
                                  color: AppColors.black87,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const TextSpan(
                                text: 'To: ',
                                style: TextStyle(
                                  color: AppColors.grey,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              TextSpan(
                                text: endDate,
                                style: const TextStyle(
                                  color: AppColors.black87,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),

                // ✅ زر طلب العرض
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.kPrimary,
                      padding: const EdgeInsetsDirectional.symmetric(
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: offer.isAllowedToOrder
                        ? HelperFunctions.status(offer) != OfferStatus.Active
                              ? null
                              : () {
                                  // هنا تنادي دالة الطلب
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    CustomSnackBar(
                                      message: 'Offer Requested Successfully',
                                      title: 'Success',
                                      contentType: ContentType.success,
                                    ),
                                  );
                                }
                        : null,
                    icon: const Icon(Icons.local_offer, color: AppColors.white),
                    label: const Text(
                      'Request Offer',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white,
                      ),
                    ),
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
