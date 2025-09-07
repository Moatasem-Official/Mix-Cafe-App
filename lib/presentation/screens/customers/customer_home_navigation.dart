import 'package:flutter/material.dart';
import 'package:bottom_bar/bottom_bar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mix_cafe_app/constants/app_colors.dart';
import '../../../bussines_logic/cubits/customer/cart_screen/cubit/cart_screen_cubit.dart';
import 'offers_screen.dart';
import 'customer_cart_screen.dart';
import 'customer_home_screen.dart';
import 'customer_orders_screen.dart';
import 'customer_profile_screen.dart';

class CustomerHomeNavigation extends StatefulWidget {
  const CustomerHomeNavigation({super.key});

  @override
  State<CustomerHomeNavigation> createState() => _CustomerHomeNavigationState();
}

class _CustomerHomeNavigationState extends State<CustomerHomeNavigation> {
  int _currentPage = 0;
  final _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        children: const [
          CustomerHomeScreen(),
          CustomerCartScreen(),
          CustomerOrdersScreen(),
          CustomerOffersScreen(),
          CustomerProfileScreen(),
        ],
        onPageChanged: (index) {
          setState(() => _currentPage = index);
        },
      ),
      bottomNavigationBar: BottomBar(
        selectedIndex: _currentPage,
        onTap: (int index) {
          _pageController.jumpToPage(index);
          setState(() => _currentPage = index);
        },
        backgroundColor: Theme.of(
          context,
        ).bottomNavigationBarTheme.backgroundColor,
        items: <BottomBarItem>[
          BottomBarItem(
            icon: const Icon(Icons.home_outlined),
            title: const Text('Home'),
            activeColor: Theme.of(context).primaryColor,
            inactiveColor: Theme.of(
              context,
            ).bottomNavigationBarTheme.unselectedItemColor,
          ),
          BottomBarItem(
            icon: Badge(
              backgroundColor: const Color.fromARGB(255, 165, 101, 56),
              label: BlocBuilder<CartScreenCubit, CartScreenState>(
                builder: (context, state) {
                  final cubit = context.read<CartScreenCubit>();

                  if (state is CartScreenSuccess) {
                    return Text(
                      state.products.length.toString(),
                      style: const TextStyle(color: Colors.white),
                    );
                  }
                  return Text(
                    cubit.cartProducts.length.toString(),
                    style: const TextStyle(color: Colors.white),
                  );
                },
              ),
              child: const Icon(Icons.shopping_cart_outlined),
            ),
            title: const Text('Cart'),
            activeColor: Theme.of(context).primaryColor,
            inactiveColor: Theme.of(
              context,
            ).bottomNavigationBarTheme.unselectedItemColor,
          ),
          BottomBarItem(
            icon: const Icon(Icons.receipt_long_outlined),
            title: const Text('Orders'),
            activeColor: Theme.of(context).primaryColor,
            inactiveColor: Theme.of(
              context,
            ).bottomNavigationBarTheme.unselectedItemColor,
          ),
          BottomBarItem(
            icon: const Icon(Icons.card_giftcard_outlined),
            title: const Text('Offers'),
            activeColor: Theme.of(context).primaryColor,
            inactiveColor: Theme.of(
              context,
            ).bottomNavigationBarTheme.unselectedItemColor,
          ),
          BottomBarItem(
            icon: const Icon(Icons.person_outline),
            title: const Text('Profile'),
            activeColor: Theme.of(context).primaryColor,
            inactiveColor: Theme.of(
              context,
            ).bottomNavigationBarTheme.unselectedItemColor,
          ),
        ],
      ),
    );
  }
}
