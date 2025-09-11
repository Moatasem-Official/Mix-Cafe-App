import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mix_cafe_app/bussines_logic/cubits/sharedPrefference/shared_pref_cubit.dart';
import '../../constants/app_assets.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadUserRoleAndNavigate();
    });
  }

  Future<void> _loadUserRoleAndNavigate() async {
    // نخلي السبلاتش باين شوية
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    final currentUser = FirebaseAuth.instance.currentUser;
    final sharedPref = context.read<SharedPrefCubit>();

    // 🟢 الحالة الأولى: مفيش يوزر مسجل دخول
    if (currentUser == null) {
      if (!sharedPref.isOnBoardingSeen) {
        Navigator.pushReplacementNamed(context, '/onboardingScreen');
      } else {
        Navigator.pushReplacementNamed(context, '/customerLogin');
      }
      return;
    }

    // 🟢 الحالة الثانية: فيه يوزر → نجيب الـ role من Firestore
    try {
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUser.uid)
          .get();

      if (!mounted) return;

      if (userDoc.exists && userDoc.data() != null) {
        final role = userDoc.data()!['userRole'];

        if (role == 'admin') {
          Navigator.pushReplacementNamed(context, '/adminHomeScreen');
        } else if (role == 'customer') {
          if (currentUser.emailVerified) {
            Navigator.pushReplacementNamed(context, '/customerHomeNavigation');
          } else {
            Navigator.pushReplacementNamed(context, '/customerLogin');
          }
        } else {
          Navigator.pushReplacementNamed(context, '/onboardingScreen');
        }
      } else {
        Navigator.pushReplacementNamed(context, '/onboardingScreen');
      }
    } catch (e) {
      if (!mounted) return;
      debugPrint("❌ خطأ في Firestore: $e");
      Navigator.pushReplacementNamed(context, '/onboardingScreen');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Center(
        child: Image.asset(Assets.mixCafeImageLogo, width: 300, height: 300),
      ),
    );
  }
}
