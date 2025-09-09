import 'package:flutter/material.dart';
import 'package:mix_cafe_app/constants/app_colors.dart';
import 'package:mix_cafe_app/data/model/offer_model.dart';
import 'package:mix_cafe_app/presentation/widgets/admin/Offers_Screen/offer_card/helper_functions.dart';
import 'package:mix_cafe_app/presentation/widgets/customer/customer_offers_screen/custom_offer_status_badge.dart';

class FantasticOfferCard extends StatelessWidget {
  final List<Offer> offers;
  final int index;

  const FantasticOfferCard({
    super.key,
    required this.offers,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final Offer currentOffer = offers[index];
    final OfferStatus status = HelperFunctions.status(currentOffer);

    // **********************************************
    // لوحة الألوان الجديدة والمتناسقة
    const Color primaryCardBaseColor = Color.fromARGB(
      255,
      165,
      101,
      56,
    ); // اللون البني الذهبي الأساسي
    const Color cardBackgroundColor = Color.fromARGB(
      255,
      30,
      25,
      20,
    ); // خلفية داكنة جداً
    const Color glowingAccentColor1 = Color.fromARGB(
      255,
      255,
      200,
      100,
    ); // لون ذهبي فاتح للتوهج
    const Color glowingAccentColor2 = Color.fromARGB(
      255,
      255,
      160,
      0,
    ); // لون برتقالي ذهبي للتوهج
    const Color textHighlightColor = Color.fromARGB(
      255,
      255,
      240,
      220,
    ); // لون فاتح للنصوص
    // **********************************************

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      decoration: BoxDecoration(
        color: cardBackgroundColor, // خلفية الكارد أصبحت داكنة جدًا
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: glowingAccentColor2.withOpacity(0.4), // توهج برتقالي ذهبي
            blurRadius: 25,
            spreadRadius: 5,
            offset: const Offset(0, 8),
          ),
        ],
        border: Border.all(
          color: glowingAccentColor1.withOpacity(0.6), // إطار ذهبي فاتح متوهج
          width: 2,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Stack(
          children: [
            // الصورة الخلفية مع تأثير تدرج وتوهج
            Container(
              height: 250,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(currentOffer.imageUrl),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black.withOpacity(
                      0.5,
                    ), // تعتيم أكثر قليلاً لإبراز التوهجات
                    BlendMode.darken,
                  ),
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      cardBackgroundColor.withOpacity(
                        0.1,
                      ), // تدرج من شفاف إلى لون الخلفية الداكن
                      cardBackgroundColor.withOpacity(0.7),
                    ],
                  ),
                ),
              ),
            ),
            // عنوان العرض - بأسلوب خيالي متوهج ومرن
            Positioned(
              bottom: 25,
              left: 20,
              right: 20,
              child: Column(
                // استخدام Column لمرونة النص
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    currentOffer.title,
                    style: TextStyle(
                      color: textHighlightColor, // لون النص الفاتح
                      fontSize: 24, // تقليل حجم الخط قليلاً ليتناسب
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          color: glowingAccentColor1.withOpacity(
                            0.7,
                          ), // توهج ذهبي فاتح للنص
                          blurRadius: 8,
                          offset: const Offset(0, 0),
                        ),
                      ],
                    ),
                    maxLines: 2, // يظل سطرين
                    overflow:
                        TextOverflow.ellipsis, // يضيف ... إذا كان النص أطول
                    softWrap: true, // يسمح بتغليف النص
                  ),
                  const SizedBox(height: 5), // مسافة صغيرة
                  // يمكنك إضافة وصف مختصر هنا إذا أردت
                  // Text(
                  //   'تفاصيل العرض هنا لو كان هناك وصف.',
                  //   style: TextStyle(
                  //     color: textHighlightColor.withOpacity(0.8),
                  //     fontSize: 14,
                  //   ),
                  //   maxLines: 1,
                  //   overflow: TextOverflow.ellipsis,
                  // ),
                ],
              ),
            ),

            // شارة حالة العرض - بتصميم أكثر حداثة
            Positioned(
              top: 15,
              right: 15,
              child: OfferStatusBadge(offer: currentOffer),
            ),

            // زر "Order Now" - بتصميم مستقبلي ومضيء
            offers[index].isAllowedToOrder
                ? Positioned(
                    top: 15,
                    left: 15,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: LinearGradient(
                          colors: status != OfferStatus.Expired
                              ? [
                                  glowingAccentColor1, // لون ذهبي فاتح
                                  glowingAccentColor2, // لون برتقالي ذهبي
                                ]
                              : [
                                  glowingAccentColor1.withAlpha(
                                    100,
                                  ), // ذهبي فاتح (باهت)
                                  glowingAccentColor2.withAlpha(
                                    100,
                                  ), // برتقالي ذهبي (باهت)
                                ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color:
                                (status != OfferStatus.Expired
                                        ? glowingAccentColor2 // توهج الزر البرتقالي الذهبي
                                        : Colors.grey)
                                    .withOpacity(0.6),
                            blurRadius: 15,
                            spreadRadius: 1,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: MaterialButton(
                        minWidth: 130,
                        height: 50,
                        onPressed: status != OfferStatus.Expired
                            ? () => Navigator.pushNamed(
                                context,
                                '/customerOfferDetailsScreen',
                                arguments: currentOffer,
                              )
                            : null,
                        child: Text(
                          // لا داعي لـ const هنا بسبب متغير اللون
                          'Order Now',
                          style: TextStyle(
                            color:
                                cardBackgroundColor, // لون النص على الزر يكون بلون الخلفية الداكنة
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
