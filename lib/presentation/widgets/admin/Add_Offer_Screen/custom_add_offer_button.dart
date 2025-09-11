import 'package:flutter/material.dart';

class CustomAddOfferButton extends StatelessWidget {
  const CustomAddOfferButton({super.key, required this.onAddOffer});

  final Function() onAddOffer;

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = const Color.fromARGB(255, 165, 101, 56);
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onAddOffer,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsetsDirectional.all(12),
          backgroundColor: primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          'Add Offer',
          style: TextStyle(
            fontSize: 18,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
