import 'package:flutter/material.dart';
import 'package:mix_cafe_app/constants/app_colors.dart';

class CustomDeleteEditOfferCard extends StatelessWidget {
  const CustomDeleteEditOfferCard({
    super.key,
    required this.onDelete,
    required this.onEdit,
  });

  final Function() onDelete;
  final Function() onEdit;

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = const Color.fromARGB(255, 165, 101, 56);
    return Container(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          TextButton.icon(
            onPressed: onEdit,
            icon: Icon(Icons.edit, size: 20, color: primaryColor),
            label: Text('Edit', style: TextStyle(color: primaryColor)),
          ),
          const SizedBox(width: 8),
          TextButton.icon(
            onPressed: () async {
              final shouldDelete = await showDialog<bool?>(
                context: context,
                builder: (context) => AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  icon: const Icon(
                    Icons.delete,
                    color: Color.fromARGB(255, 165, 101, 56),
                    size: 32,
                  ),
                  title: Text(
                    'Delete Offer ?',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  content: Text(
                    'Are you sure you want to permanently delete this offer? This action cannot be undone.',
                    style: TextStyle(),
                  ),
                  actions: <Widget>[
                    TextButton(
                      child: Text(
                        'No',
                        style: TextStyle(color: AppColors.kPrimary),
                      ),
                      onPressed: () => Navigator.pop(context, false),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: Text(
                        'Yes',
                        style: TextStyle(color: AppColors.kPrimary),
                      ),
                    ),
                  ],
                ),
              );

              if (shouldDelete == true) {
                onDelete();
              }
            },
            icon: Icon(
              Icons.delete_outline,
              size: 20,
              color: Colors.red.shade700,
            ),
            label: Text('Delete', style: TextStyle(color: Colors.red.shade700)),
          ),
        ],
      ),
    );
  }
}
