import 'package:flutter/material.dart';
import 'package:mix_cafe_app/constants/app_colors.dart';
import '../../../../data/model/product_model.dart';

class CustomCartItemContainer extends StatelessWidget {
  const CustomCartItemContainer({
    super.key,
    required this.productName,
    required this.productPrice,
    required this.productImage,
    required this.productQuantity,
    required this.onDelete,
    required this.onAdd,
    required this.onMinus,
    this.product,
  });

  final ProductModel? product;
  final String productName;
  final double productPrice;
  final int productQuantity;
  final String productImage;
  final Function() onDelete;
  final Function() onAdd;
  final Function() onMinus;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => Navigator.pushNamed(
        context,
        '/customerShowProductDetails',
        arguments: {'product': product, 'isAdminProduct': false},
      ),
      child: Container(
        margin: const EdgeInsetsDirectional.symmetric(
          vertical: 8,
          horizontal: 4,
        ),
        padding: const EdgeInsetsDirectional.all(12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.grey.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                productImage,
                height: 50,
                width: 50,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    productName,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    productPrice == 0
                        ? 'Free'
                        : 'EGP ${productPrice.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.cartPricetextColor, // لون قريب من الصورة
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.cartContainerColor, // لون بيج فاتح
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: Icon(Icons.remove, size: 18),
                    onPressed: onMinus,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  productQuantity.toString(),
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(width: 8),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.cartContainerColor, // لون بيج فاتح
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: Icon(Icons.add, size: 18),
                    onPressed: onAdd,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 10),
            IconButton(
              onPressed: () async {
                final shouldProceed = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Icon(
                      Icons.delete_forever,
                      color: AppColors.kPrimary,
                      size: 40,
                    ),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Delete Item',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Are you sure you want to delete this item from the cart?',
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: Text(
                          'Cancel',
                          style: TextStyle(color: AppColors.grey600),
                        ),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: Text(
                          'Delete',
                          style: TextStyle(color: AppColors.kPrimary),
                        ),
                      ),
                    ],
                  ),
                );
                if (shouldProceed == true) {
                  onDelete();
                }
              },
              icon: const Icon(Icons.delete_outline),
              color: AppColors.grey600,
            ),
          ],
        ),
      ),
    );
  }
}
