import 'package:flutter/material.dart';
import 'package:mix_cafe_app/constants/app_colors.dart';

/// A professional and beautiful widget to display when a search returns no results.
///
/// This widget is designed to be visually appealing and informative,
/// featuring a subtle fade-in and slide-up animation, a clear icon,
/// and customizable title and subtitle texts.
class CustomEmptySearchWidget extends StatelessWidget {
  /// The main title to be displayed.
  /// Defaults to 'لا توجد نتائج'.
  final String title;

  /// The subtitle or description text.
  /// Defaults to a helpful tip for the user.
  final String subtitle;

  /// The icon to be displayed.
  /// Defaults to a 'search_off' icon.
  final IconData icon;

  const CustomEmptySearchWidget({
    super.key,
    this.title = 'No Results Found',
    this.subtitle =
        'Try Adjusting Your Search Or Filter To Find What You Are Looking For.',
    this.icon = Icons.search_off_rounded,
  });

  @override
  Widget build(BuildContext context) {
    // Using TweenAnimationBuilder to create a smooth fade-in and slide-up animation.
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          // Animate opacity from 0 to 1
          opacity: value,
          child: Transform.translate(
            // Animate vertical position to create a slide-up effect
            offset: Offset(0, 30 * (1 - value)),
            child: child,
          ),
        );
      },
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // The main icon, styled to match the theme.
              Icon(icon, size: 100, color: AppColors.kPrimary),
              const SizedBox(height: 24),

              // The title text, with a prominent style.
              Text(
                title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.kPrimary,
                ),
              ),
              const SizedBox(height: 12),

              // The subtitle text, offering guidance to the user.
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).hintColor,
                  height: 1.5, // Line height for better readability
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
