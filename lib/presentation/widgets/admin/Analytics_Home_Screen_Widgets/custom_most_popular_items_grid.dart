import 'package:flutter/material.dart';
import 'package:mix_cafe_app/presentation/widgets/admin/Analytics_Home_Screen_Widgets/most_popular_items_card/custom_most_popular_items_card.dart';
import 'dart:math';

import '../../../../data/model/product_model.dart';

class CustomMostPopularItemsGrid extends StatelessWidget {
  const CustomMostPopularItemsGrid({super.key, required this.items});

  final List<ProductModel> items;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.0,
        mainAxisSpacing: 16.0,
        childAspectRatio: 0.75,
      ),
      itemCount: min(4, items.length),
      itemBuilder: (context, index) {
        final item = items[index];
        return GestureDetector(
          onTap: () => Navigator.pushNamed(
            context,
            '/customerShowProductDetails',
            arguments: {'product': item, 'isAdminProduct': true},
          ),
          child: MostPopularItemsCard(
            name: item.name,
            description: item.description,
            price: item.price,
            imagePath: item.imageUrl,
            rating: 4.5,
          ),
        );
      },
    );
  }
}
