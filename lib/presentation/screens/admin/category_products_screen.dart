import 'dart:math';

import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mix_cafe_app/data/helpers/custom_snack_bar.dart';
import 'package:mix_cafe_app/data/helpers/when_loading_widget.dart';
import 'package:mix_cafe_app/data/model/product_model.dart';
import 'package:mix_cafe_app/presentation/widgets/admin/Products_Screen_Widgets/custom_admin_empty_products.dart';
import '../../widgets/admin/Products_Screen_Widgets/edit_product_widget/custom_edit_product_widget.dart';
import '../../../bussines_logic/cubits/admin/categories_screen/cubit/categories_cubit.dart';
import 'add_product_information_form.dart';
import '../../widgets/admin/Products_Screen_Widgets/product_templete/custom_product_templete.dart';

class CategoryProductsScreen extends StatefulWidget {
  const CategoryProductsScreen({super.key, required this.categoryId});

  final int categoryId;

  @override
  State<CategoryProductsScreen> createState() => _CategoryProductsScreenState();
}

class _CategoryProductsScreenState extends State<CategoryProductsScreen>
    with AutomaticKeepAliveClientMixin<CategoryProductsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CategoriesCubit>().getProducts(widget.categoryId);
  }

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Stack(
      children: [
        BlocListener<CategoriesCubit, CategoriesState>(
          listener: (context, state) {
            if (state is DeleteProductLoading) {
              if (!mounted) return;
              setState(() {
                isLoading = true;
              });
            } else {
              setState(() {
                if (!mounted) return;
                isLoading = false;
              });
            }
            if (state is DeleteProductSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                CustomSnackBar(
                  message: state.message,
                  title: 'Success',
                  contentType: ContentType.success,
                ),
              );
            } else if (state is DeleteProductError) {
              ScaffoldMessenger.of(context).showSnackBar(
                CustomSnackBar(
                  message: state.errorMessage,
                  title: 'Error',
                  contentType: ContentType.failure,
                ),
              );
            }
          },
          child: Scaffold(
            backgroundColor: Colors.white,
            floatingActionButton: Padding(
              padding: const EdgeInsetsDirectional.only(bottom: 16, end: 16),
              child: FloatingActionButton.extended(
                heroTag: 'fab-${widget.categoryId}',
                backgroundColor: const Color(0xFFA0522D),
                elevation: 4,
                icon: const Icon(Icons.add, size: 22, color: Colors.white),
                label: const Text(
                  "Add Product",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BlocProvider.value(
                        value: context.read<CategoriesCubit>(),
                        child: ProductInformationForm(
                          categoryId: widget.categoryId,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
            body: RefreshIndicator(
              onRefresh: () async {
                await context.read<CategoriesCubit>().getProducts(
                  widget.categoryId,
                );
              },
              color: const Color(0xFFA0522D),
              backgroundColor: const Color.fromARGB(255, 255, 226, 212),
              strokeWidth: 2,
              child: BlocBuilder<CategoriesCubit, CategoriesState>(
                builder: (context, state) {
                  if (state is ProductsLoading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: Color.fromARGB(255, 165, 101, 56),
                      ),
                    );
                  } else if (state is ProductsEmpty) {
                    return Center(child: CustomAdminEmptyProducts());
                  } else if (state is ProductsError) {
                    return Center(child: Text(state.errorMessage));
                  } else if (state is ProductsLoaded) {
                    return ListView.builder(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsetsDirectional.all(8),
                      itemCount: state.products.length,
                      itemBuilder: (context, index) {
                        final product = ProductModel(
                          name: state.products[index].name,
                          description: state.products[index].description,
                          price: state.products[index].price,
                          imageUrl: state.products[index].imageUrl,
                          hasDiscount: state.products[index].hasDiscount,
                          discountedPrice:
                              state.products[index].discountedPrice,
                          discountPercentage:
                              state.products[index].discountPercentage,
                          isAvailable: state.products[index].isAvailable,
                          id: state.products[index].id,
                          category: state.products[index].category,
                          isBestSeller: state.products[index].isBestSeller,
                          isFeatured: state.products[index].isFeatured,
                          isNew: state.products[index].isNew,
                          quantity: state.products[index].quantity,
                          startDiscount: state.products[index].startDiscount,
                          endDiscount: state.products[index].endDiscount,
                          timestamp: state.products[index].timestamp,
                        );
                        return CustomProductTemplate(
                          product: product, // 👈 هنا أضفتها
                          onEdit: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => BlocProvider.value(
                                  value: context.read<CategoriesCubit>(),
                                  child: CustomEditProductWidget(
                                    productModel: state.products[index],
                                    categoryId: widget.categoryId,
                                  ),
                                ),
                              ),
                            );
                          },
                          onDelete: () async {
                            final shouldDelete = await showDialog<bool?>(
                              context: context,
                              builder: (_) {
                                return AlertDialog(
                                  title: const Text('Delete Product'),
                                  content: const Text(
                                    'Do You Want To Delete This Item ?',
                                  ),
                                  actions: [
                                    TextButton(
                                      child: const Text('No'),
                                      onPressed: () =>
                                          Navigator.pop(context, false),
                                    ),
                                    TextButton(
                                      child: const Text('Yes'),
                                      onPressed: () async =>
                                          Navigator.pop(context, true),
                                    ),
                                  ],
                                );
                              },
                            );
                            if (shouldDelete == true) {
                              context.read<CategoriesCubit>().deleteProduct(
                                state.products[index].id,
                                widget.categoryId,
                              );
                            }
                          },
                        );
                      },
                    );
                  } else {
                    return const SizedBox.shrink();
                  }
                },
              ),
            ),
          ),
        ),
        isLoading ? const WhenLoadingLogInWidget() : const SizedBox.shrink(),
      ],
    );
  }

  @override
  bool get wantKeepAlive => true;
}
