import 'package:flutter/material.dart';
import 'package:mix_cafe_app/data/model/product_model.dart';
import 'custom_offer_percentage.dart';
import 'custom_product_column_info.dart';
import '../../../../../constants/app_assets.dart';

class CustomProductTemplate extends StatelessWidget {
  const CustomProductTemplate({
    super.key,
    required this.product,
    required this.onDelete,
    required this.onEdit,
  });

  final ProductModel product;
  final Function() onDelete;
  final Function() onEdit;

  @override
  Widget build(BuildContext context) {
    final safeImage = (product.imageUrl.isEmpty || product.imageUrl == 'null')
        ? 'https://via.placeholder.com/100'
        : product.imageUrl;

    final safeDiscount = product.discountPercentage ?? 0;

    return GestureDetector(
      onTap: () => Navigator.pushNamed(
        context,
        '/customerShowProductDetails',
        arguments: {'product': product, 'isAdminProduct': true},
      ),
      child: Container(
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
                if (product.hasDiscount && safeDiscount > 0)
                  CustomOfferPercentage(discountPercentage: safeDiscount),
              ],
            ),
            const SizedBox(width: 16),
            CustomProductColumnInfo(
              productName: product.name,
              productDescription: product.description,
              productPrice: product.price,
              discountPrice: product.discountedPrice,
              isHasDiscount: product.hasDiscount,
              onDelete: onDelete,
              onEdit: onEdit,
            ),
          ],
        ),
      ),
    );
  }
}
