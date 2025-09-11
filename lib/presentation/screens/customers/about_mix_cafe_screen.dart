import 'package:flutter/material.dart';
import 'package:mix_cafe_app/constants/app_colors.dart';
import '../../../constants/app_assets.dart';

class AboutMixCafeScreen extends StatelessWidget {
  const AboutMixCafeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.kPrimary,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'About Mix Cafe',
          style: TextStyle(
            color: AppColors.kPrimary,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.white, // لون كوفي أنيق
        surfaceTintColor: AppColors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsetsDirectional.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // الشعار أو صورة معبرة
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  Assets.mixCafeImageLogo,
                  height: 200,
                  width: 200,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // العنوان الرئيسي
            const Text(
              'Welcome to Mix Cafe',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.kPrimary,
              ),
            ),
            const SizedBox(height: 12),

            // الوصف الرئيسي
            const Text(
              'Mix Cafe is your ultimate destination for the perfect blend of coffee, cozy atmosphere, and a unique café experience. Since our beginning, we have been committed to serving freshly brewed coffee, delicious pastries, and handcrafted beverages in a warm and inviting space.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 20),

            // مهمتنا
            const Text(
              'Our Mission',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.kPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'To deliver the best quality coffee and food, and to create a community space where everyone feels welcome and relaxed.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 20),

            // رؤيتنا
            const Text(
              'Our Vision',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.kPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'To become a leading café brand known for innovation, flavor, and exceptional customer experience.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 40),

            // تذييل
            const Center(
              child: Text(
                '© 2025 Mix Cafe. All rights reserved.',
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
