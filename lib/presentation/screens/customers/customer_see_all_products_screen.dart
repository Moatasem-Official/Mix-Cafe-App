import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mix_cafe_app/bussines_logic/cubits/customer/cart_screen/cubit/cart_screen_cubit.dart';
import 'package:mix_cafe_app/data/helpers/when_loading_widget.dart';
import 'package:mix_cafe_app/presentation/widgets/customer/customer_see_all_products/custom_empty_search_widget.dart';
import '../../../bussines_logic/cubits/customer/see_all_products_screen/cubit/see_all_products_cubit.dart';
import '../../../data/model/product_model.dart';
import '../../widgets/customer/customer_see_all_products/custom_product_card.dart';

class CustomerSeeAllProductsScreen extends StatefulWidget {
  const CustomerSeeAllProductsScreen({
    super.key,
    required this.products,
    required this.isAdminProduct,
  });

  final List<ProductModel> products;
  final bool isAdminProduct;

  @override
  State<CustomerSeeAllProductsScreen> createState() =>
      _CustomerSeeAllProductsScreenState();
}

class _CustomerSeeAllProductsScreenState
    extends State<CustomerSeeAllProductsScreen> {
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<SeeAllProductsCubit>().showAllProducts(widget.products);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return BlocListener<CartScreenCubit, CartScreenState>(
      listener: (context, state) {
        if (state is AddProductToCartLoading) {
          if (!mounted) return;
          setState(() {
            isLoading = true;
          });
        } else {
          if (!mounted) return;
          setState(() {
            isLoading = false;
          });
        }
      },
      child: Stack(
        children: [
          Scaffold(
            appBar: CustomerAppBar(
              searchController: searchController,
              onSearchPressed: () {
                context.read<SeeAllProductsCubit>().searchProducts(
                  searchController.text,
                  widget.products,
                );
              },
            ),
            backgroundColor: const Color.fromARGB(255, 255, 253, 251),
            body: SingleChildScrollView(
              child: BlocBuilder<SeeAllProductsCubit, SeeAllProductsState>(
                builder: (context, state) {
                  if (state is SeeAllProductsLoading) {
                    return SizedBox(
                      height:
                          MediaQuery.of(context).size.height -
                          kToolbarHeight -
                          60,
                      child: const Center(
                        child: CircularProgressIndicator(
                          color: Color.fromARGB(255, 165, 101, 56),
                        ),
                      ),
                    );
                  } else if (state is SeeAllProductsLoaded) {
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsetsDirectional.all(16.0),
                          child: ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: widget.products.length,
                            itemBuilder: (context, index) {
                              return ProductCard(
                                isAdminProduct: widget.isAdminProduct,
                                name: widget.products[index].name,
                                price: widget.products[index].price,
                                imageUrl: widget.products[index].imageUrl,
                                product: widget.products[index],
                                onAddToCart: () => context
                                    .read<CartScreenCubit>()
                                    .addProductToCart(state.products[index]),
                                discountPercentage: double.parse(
                                  (100 -
                                          ((state
                                                      .products[index]
                                                      .discountedPrice /
                                                  state.products[index].price) *
                                              100))
                                      .toStringAsFixed(2),
                                ),
                                hasDiscount: state.products[index].hasDiscount,
                                isAvailable: state.products[index].isAvailable,
                                quantity: state.products[index].quantity,
                                offerEndDate: state.products[index].endDiscount,
                                offerStartDate:
                                    state.products[index].startDiscount,
                              );
                            },
                          ),
                        ),
                      ],
                    );
                  } else if (state is SeeAllProductsSearch) {
                    if (state.searchResults.isEmpty) {
                      return SizedBox(
                        height:
                            MediaQuery.of(context).size.height -
                            kToolbarHeight -
                            60,
                        child: const Center(child: CustomEmptySearchWidget()),
                      );
                    } else {
                      return SizedBox(
                        height: MediaQuery.of(context).size.height,
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsetsDirectional.all(16.0),
                              child: ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: state.searchResults.length,
                                itemBuilder: (context, index) {
                                  return ProductCard(
                                    isAdminProduct: widget.isAdminProduct,
                                    name: state.searchResults[index].name,
                                    price: state.searchResults[index].price,
                                    imageUrl:
                                        state.searchResults[index].imageUrl,
                                    product: state.searchResults[index],
                                    onAddToCart: () => context
                                        .read<CartScreenCubit>()
                                        .addProductToCart(
                                          state.searchResults[index],
                                        ),
                                    discountPercentage: double.parse(
                                      (100 -
                                              ((state
                                                          .searchResults[index]
                                                          .discountedPrice /
                                                      state
                                                          .searchResults[index]
                                                          .price) *
                                                  100))
                                          .toStringAsFixed(2),
                                    ),
                                    hasDiscount:
                                        state.searchResults[index].hasDiscount,
                                    isAvailable:
                                        state.searchResults[index].isAvailable,
                                    quantity:
                                        state.searchResults[index].quantity,
                                    offerStartDate: state
                                        .searchResults[index]
                                        .startDiscount,
                                    offerEndDate:
                                        state.searchResults[index].endDiscount,
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                  } else if (state is SeeAllProductsError) {
                    return Center(child: Text(state.message));
                  } else {
                    return const Center(child: Text('Something went wrong!'));
                  }
                },
              ),
            ),
          ),
          isLoading ? WhenLoadingLogInWidget() : const SizedBox.shrink(),
        ],
      ),
    );
  }
}

class CustomerAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomerAppBar({
    super.key,
    required this.searchController,
    required this.onSearchPressed,
  });

  final TextEditingController searchController;
  final Function() onSearchPressed;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white, // لون بيج فاتح
      elevation: 0,
      title: const Text(
        'All Products',
        style: TextStyle(
          color: Color.fromARGB(255, 165, 101, 56),
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios_new_rounded,
          color: Color.fromARGB(255, 165, 101, 56),
        ),
        onPressed: () => Navigator.of(context).pop(),
      ),
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: Padding(
          padding: const EdgeInsetsDirectional.only(start: 16, end: 16),
          child: Container(
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: TextField(
              controller: searchController,
              style: const TextStyle(fontFamily: 'Montserrat'),
              decoration: InputDecoration(
                hintText: 'Search Products...',
                hintStyle: TextStyle(color: Color.fromARGB(255, 165, 101, 56)),
                border: InputBorder.none,
                prefixIcon: Icon(
                  Icons.search,
                  color: Color.fromARGB(255, 165, 101, 56),
                ),
              ),
              onChanged: (value) => onSearchPressed(),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(130);
}
