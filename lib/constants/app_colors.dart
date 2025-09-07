import 'dart:ui';

import 'package:flutter/material.dart';

class AppColors {
  static const Color kCoffeeLight = Color(0xFFEADBC8);
  static const Color kCoffeeDark = Color(0xFF4B3621);
  static const Color kAccentBrown = Color(0xFF6F4E37);
  static const Color kAccentOrange = Color(0xFFC38154);
  // ######
  static const Color kBlack = Color(0xFF000000);

  static const Color kTransparent = Color(0x00000000);

  static const Color kPrimary = Color.fromARGB(255, 165, 101, 56);
  static const Color kBottomBarUnSelectedColor = Color.fromARGB(
    255,
    165,
    101,
    56,
  );
  static const Color kBottomBarSelectedColor = Color.fromARGB(
    255,
    165,
    101,
    56,
  );
  // Customer Order Card
  // Browns
  static const brownDark = Color(0xFF4E342E);
  static const brownExtraDark = Color(0xFF3E2723);
  static const brownRich = Color(0xFFC38154);
  static const brownGold = Color(0xFFC58B3E);

  // Reds
  static const redDark = Color(0xFFC62828);

  // Greens
  static const greenDark = Color(0xFF2E7D32);

  // Oranges
  static const orangeAmber = Color(0xFFEF6C00);

  // Blue Greys
  static const blueGrey = Colors.blueGrey;
  static final blueGrey700 = Colors.blueGrey.shade700;
  static final blueGrey800 = Colors.blueGrey.shade800;

  // Greys
  static final grey600 = Colors.grey.shade600;
  static final grey300 = Colors.grey.shade300;

  // Light Greys
  static const greyLightBackground = Color(0xFFECEFF1);
  static const greyBorder = Color(0xFFCFD8DC);
  static const greyText = Color(0xFF37474F);
  static const greyTextDark = Color(0xFF455A64);

  // Backgrounds
  static const creamBackground = Color(0xFFFFFDF9);
  static const creamChip = Color(0xFFFFF9F0);
  static const white = Colors.white;
  // Customer Order Card

  // Customer Orders Screen
  // 🌟 الأساسية في كل الصفحات
  static const Color richDarkBrown = Color.fromARGB(
    255,
    165,
    101,
    56,
  ); // بني غامق غني
  static const Color saddleBrown = Color(0xFF8B4513); // بني متوسط/جلدي
  static const Color deepCoffeeBrown = Color(0xFF4E342E); // بني قهوة داكن

  // 🌟 ألوان عامة
  static const Color transparent = Colors.transparent;

  // 🌟 ألوان ب opacity
  static Color white80 = Colors.white.withOpacity(0.8);
  static Color black15 = Colors.black.withOpacity(0.15);
  static Color black30 = Colors.black.withOpacity(0.3);
  // Customer Orders Screen

  // Customer Home Screen
  static const Color kFilterSelectedContainerColor = Color.fromARGB(
    255,
    244,
    206,
    134,
  );
  static const Color kFilterUnSelectedContainerTextColor = Colors.black87;
  static const Color kFilterIconColor = Colors.orange;
  static const Color kSeeAllTextColor = Color.fromARGB(255, 193, 132, 0);
  // Customer Home Screen

  // Customer Home Screen Card
  // 🌟 أساسية
  static const Color cardBackground = Color(0xFFFFF8F0);
  static const Color productName = Color(0xFF4E342E); // قهوة غامق
  static const Color walletIcon = Color(0xFF795548); // بني
  static const Color discountPrice = Color(0xFFC58B3E); // بني ذهبي
  static const Color bagIcon = Color(0xFF8D6E63); // بني رمادي

  // 🌟 نصوص عامة
  static const Color black54 = Colors.black54;
  static const Color grey = Colors.grey;

  // 🌟 خصومات وعروض
  static final Color discountBadge = Colors.deepOrange.shade300;
  static const Color offerText = Colors.orange;

  // 🌟 حالة المنتج
  static const Color available = Colors.green;
  static const Color notAvailable = Colors.red;
  // Customer Home Screen Card

  // Customer Profile Screen
  static const Color profileItemIconBackground = Color.fromARGB(
    255,
    238,
    47,
    47,
  );
  static const Color profileItemBackground = Color.fromARGB(255, 190, 69, 69);
  static Color profileAccountTypeColor = Color.fromARGB(
    255,
    196,
    110,
    13,
  ).withOpacity(0.1);
  static Color profileAccountTypeTextColor = Color.fromARGB(255, 196, 110, 13);
  static Color profileDividerColor = Color.fromARGB(255, 227, 227, 227);
  static Color profileRowItemColor = Color.fromARGB(255, 216, 165, 52);
  static Color profileRowItemContainerColor = Color.fromARGB(
    255,
    196,
    110,
    13,
  ).withOpacity(0.1);
  // Customer Profile Screen
  
  // Customer Offers Screen Card
  static const Color black87 = Colors.black87;
  static Color grey100 = Colors.grey.shade100;
  // Customer Offers Screen Card

  // Customer Cart Screen
  static const Color cartContainerColor = const Color(0xFFF3EFEA);
  static const Color cartPricetextColor = Color(0xFF9C6B1C);
  static const Color cartClipPathColor = const Color(
            0xFFF9F5EF,
          );
  static const Color cartCheckOutContainerColor = const Color(0xFFFFFDF9);
  static const Color cartCheckOutContainerTitleColor = const Color(0xFF4E342E);
  static const Color cartCheckOutContainerDividerColor = Color(0xFFD7CCC8);
  static const Color cartCheckOutContainerPriceColor = const Color(0xFF4E342E);
  static const Color cartCheckOutContainerTotalTextPriceColor = const Color(0xFF3E2723);
  static const Color cartCheckOutContainerTotalValuePriceColor = const Color(0xFF4CAF50);
  static const Color cartCheckOutContainerNotTotalTextPriceColor = const Color(0xFF5D4C41);
  static const Color cartCheckOutContainerNotTotalValuePriceColor = const Color(0xFF3E2723);
  static const Color cartCheckOutContainerIconPriceColor = const Color(0xFF8D6E63);
  // Customer Cart Screen
}
