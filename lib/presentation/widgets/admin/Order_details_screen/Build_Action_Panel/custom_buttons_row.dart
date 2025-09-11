import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';

class CustomButtonsRow extends StatelessWidget {
  const CustomButtonsRow({super.key, required this.onConfirm});

  final Function() onConfirm;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton.icon(
        icon: const Icon(IconlyBold.tick_square, size: 20),
        label: Text(
          'Confirm & Update', // Shorter label
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        onPressed: onConfirm,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF4E342E),
          foregroundColor: Colors.white,
          padding: const EdgeInsetsDirectional.all(12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}
