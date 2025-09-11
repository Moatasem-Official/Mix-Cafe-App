import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mix_cafe_app/constants/app_colors.dart';
import 'package:mix_cafe_app/presentation/widgets/customer/customer_offers_screen/custom_empty_offers.dart';
import '../../../bussines_logic/cubits/customer/Offers_Screen/cubit/customer_offers_screen_cubit.dart';
import '../../../data/model/offer_model.dart';
import '../../widgets/customer/customer_offers_screen/custom_offer_card.dart';

class CustomerOffersScreen extends StatefulWidget {
  const CustomerOffersScreen({super.key});

  @override
  State<CustomerOffersScreen> createState() => _CustomerOffersScreenState();
}

class _CustomerOffersScreenState extends State<CustomerOffersScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CustomerOffersScreenCubit>().getOffers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Available Offers',
          style: TextStyle(
            color: Theme.of(context).primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        surfaceTintColor: AppColors.transparent,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Theme.of(context).primaryColor,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: BlocBuilder<CustomerOffersScreenCubit, CustomerOffersScreenState>(
        builder: (context, state) {
          if (state is CustomerOffersScreenLoading) {
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).primaryColor,
              ),
            );
          } else if (state is CustomerOffersScreenSuccess) {
            final List<Offer> offers = state.offers;

            if (offers.isEmpty) {
              return const Center(
                child: SizedBox(width: 300, child: EmptyOffersWidget()),
              );
            }

            return ListView.builder(
              padding: const EdgeInsetsDirectional.symmetric(vertical: 10),
              itemCount: offers.length,
              itemBuilder: (context, index) {
                return OfferCard(offer: offers[index]);
              },
            );
          } else if (state is CustomerOffersScreenError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: AppColors.redDark),
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}
