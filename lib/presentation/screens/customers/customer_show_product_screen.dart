import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:mix_cafe_app/data/helpers/custom_snack_bar.dart';
import 'package:mix_cafe_app/data/helpers/when_loading_widget.dart';
import '../../../bussines_logic/cubits/customer/cart_screen/cubit/cart_screen_cubit.dart';
import '../../../data/model/product_model.dart';
import '../../widgets/customer/customer_show_product_details/custom_back_botton.dart';
import '../../widgets/customer/customer_show_product_details/custom_bottom_button.dart';
import '../../widgets/customer/customer_show_product_details/custom_product_details_container.dart';

class CustomerShowProductScreen extends StatefulWidget {
  const CustomerShowProductScreen({
    super.key,
    required this.productModel,
    this.isAAdminProduct = false,
  });

  final ProductModel productModel;
  final bool isAAdminProduct;

  @override
  State<CustomerShowProductScreen> createState() =>
      _CustomerShowProductScreenState();
}

class _CustomerShowProductScreenState extends State<CustomerShowProductScreen> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BlocListener<CartScreenCubit, CartScreenState>(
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
          child: Scaffold(
            bottomNavigationBar: widget.isAAdminProduct == true
                ? null
                : CustomBottomButton(
                    isAvailable: widget.productModel.isAvailable,
                    onPressed: widget.productModel.isAvailable
                        ? () {
                            context.read<CartScreenCubit>().addProductToCart(
                              widget.productModel,
                            );
                          }
                        : null,
                  ),
            backgroundColor: Colors.white,
            body: Column(
              children: [
                Stack(
                  children: [
                    ShaderMask(
                      shaderCallback: (rect) {
                        return const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.black, Colors.transparent],
                          stops: [0.95, 1.0],
                        ).createShader(rect);
                      },
                      blendMode: BlendMode.dstIn,
                      child: Image.network(
                        widget.productModel.imageUrl,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: 500,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return SizedBox(
                            width: double.infinity,
                            height: 280,
                            child: Lottie.asset(
                              'assets/animations/Animation - 1751639954708.json',
                            ),
                          );
                        },
                      ),
                    ),
                    const Positioned(
                      top: 40,
                      left: 16,
                      child: CustomBackBotton(),
                    ),
                  ],
                ),

                Expanded(
                  child: Transform.translate(
                    offset: const Offset(0, -24),
                    child: CustomProductDetailsContainer(
                      product: widget.productModel,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        isLoading ? WhenLoadingLogInWidget() : const SizedBox.shrink(),
      ],
    );
  }
}
