import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mix_cafe_app/data/helpers/custom_snack_bar.dart';
import 'package:mix_cafe_app/data/helpers/when_loading_widget.dart';
import 'package:mix_cafe_app/presentation/widgets/admin/Offers_Screen/custom_admin_empty_offers.dart';
import '../../../bussines_logic/cubits/admin/offers_screen/cubit/offers_screen_cubit.dart';
import '../../widgets/admin/Offers_Screen/offer_card/offer_card.dart';

class OffersScreen extends StatefulWidget {
  const OffersScreen({super.key});

  @override
  State<OffersScreen> createState() => _OffersScreenState();
}

class _OffersScreenState extends State<OffersScreen> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<OffersScreenCubit>(context).getOffers();
  }

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return BlocListener<OffersScreenCubit, OffersScreenState>(
      listener: (context, state) {
        if (state is DeleteOfferSuccess) {
          setState(() {
            isLoading = false;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            CustomSnackBar(
              message: state.message,
              title: 'Success',
              contentType: ContentType.success,
            ),
          );
        } else if (state is DeleteOfferError) {
          setState(() {
            isLoading = false;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            CustomSnackBar(
              message: state.message,
              title: 'Error',
              contentType: ContentType.failure,
            ),
          );
        } else if (state is OffersScreenError) {
          ScaffoldMessenger.of(context).showSnackBar(
            CustomSnackBar(
              message: state.message,
              title: 'Error',
              contentType: ContentType.failure,
            ),
          );
        } else if (state is DeleteOfferLoading) {
          setState(() {
            isLoading = true;
          });
        }
      },
      child: Stack(
        children: [
          Scaffold(
            backgroundColor: Colors.white,
            floatingActionButton: FloatingActionButton(
              backgroundColor: Color.fromARGB(255, 165, 101, 56),
              onPressed: () =>
                  Navigator.of(context).pushNamed('/adminAddOfferScreen'),
              child: Icon(Icons.add, color: Colors.white),
            ),
            appBar: AppBar(
              elevation: 0,
              automaticallyImplyLeading: false,
              leading: IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Color.fromARGB(255, 165, 101, 56),
                ),
                onPressed: () => Navigator.of(context).pop(),
              ),
              title: const Text(
                "Offers Management",
                style: TextStyle(
                  color: Color.fromARGB(255, 165, 101, 56),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              centerTitle: true,
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.transparent,
            ),
            body: BlocBuilder<OffersScreenCubit, OffersScreenState>(
              builder: (context, state) {
                if (state is OffersScreenLoading) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: Color.fromARGB(255, 165, 101, 56),
                    ),
                  );
                }
                if (state is OffersScreenSuccess) {
                  if (state.offers.isEmpty) {
                    return Center(child: CustomAdminEmptyOffers());
                  }
                  return ListView.builder(
                    itemCount: state.offers.length,
                    itemBuilder: (context, index) {
                      return AdminOfferCard(
                        offer: state.offers[index],
                        onEdit: () {
                          Navigator.of(context).pushNamed(
                            '/editOfferForm',
                            arguments: state.offers[index],
                          );
                        },
                        onDelete: () {
                          context.read<OffersScreenCubit>().deleteOffer(
                            state.offers[index].id,
                          );
                        },
                      );
                    },
                  );
                }
                if (state is OffersScreenError) {
                  return Center(child: Text(state.message));
                }
                return Container();
              },
            ),
          ),
          isLoading ? WhenLoadingLogInWidget() : Container(),
        ],
      ),
    );
  }
}
