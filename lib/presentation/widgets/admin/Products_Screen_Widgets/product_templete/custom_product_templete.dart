import 'package:flutter/material.dart';
import 'custom_offer_percentage.dart';
import 'custom_product_column_info.dart';
import '../../../../../constants/app_assets.dart';

class CustomProductTemplate extends StatelessWidget {
  const CustomProductTemplate({
    super.key,
    required this.productName,
    required this.productDescription,
    required this.imagePath,
    required this.productPrice,
    required this.isHasDiscount,
    required this.discountPrice,
    this.discountPercentage, // nullable
    required this.onDelete,
    required this.onEdit,
  });

  final String productName;
  final String productDescription;
  final String imagePath;
  final double productPrice;
  final bool isHasDiscount;
  final double discountPrice;
  final double? discountPercentage; // 👈 nullable
  final Function() onDelete;
  final Function() onEdit;

  @override
  Widget build(BuildContext context) {
    final safeImage = (imagePath.isEmpty || imagePath == 'null')
        ? 'https://via.placeholder.com/100'
        : imagePath;

    final safeDiscount = discountPercentage ?? 0;

    return Container(
      margin: const EdgeInsetsDirectional.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      padding: const EdgeInsetsDirectional.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image with Discount Ribbon
          Stack(
            clipBehavior: Clip.none,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  safeImage,
                  width: 100,
                  height: 120,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Image.asset(
                    Assets.mixCafeCustomerFoodImage,
                    width: 100,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              if (isHasDiscount && safeDiscount > 0)
                CustomOfferPercentage(discountPercentage: safeDiscount),
            ],
          ),
          const SizedBox(width: 16),
          CustomProductColumnInfo(
            productName: productName,
            productDescription: productDescription,
            productPrice: productPrice,
            discountPrice: discountPrice,
            isHasDiscount: isHasDiscount,
            onDelete: onDelete,
            onEdit: onEdit,
          ),
        ],
      ),
    );
  }
}
