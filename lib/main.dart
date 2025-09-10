import 'package:device_preview/device_preview.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mix_cafe_app/bussines_logic/cubits/admin/orders_management_screen/cubit/orders_management_cubit.dart';
import 'package:mix_cafe_app/bussines_logic/cubits/locale/locale_cubit.dart';
import 'package:mix_cafe_app/bussines_logic/cubits/sharedPrefference/shared_pref_cubit.dart';
import 'package:mix_cafe_app/bussines_logic/cubits/theme/theme_cubit.dart';
import 'package:mix_cafe_app/constants/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'bussines_logic/cubits/customer/Offers_Screen/cubit/customer_offers_screen_cubit.dart';
import 'bussines_logic/cubits/customer/cart_screen/cubit/cart_screen_cubit.dart';
import 'app_router.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  await EasyLocalization.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/lang',
      fallbackLocale: const Locale('en'),
      child: MultiBlocProvider(
        providers: [
          BlocProvider<LocaleCubit>(create: (_) => LocaleCubit()),
          BlocProvider<ThemeCubit>(create: (_) => ThemeCubit()),
          BlocProvider<SharedPrefCubit>(
            create: (_) => SharedPrefCubit()..loadPrefs(prefs),
          ),
          BlocProvider<CartScreenCubit>(
            create: (context) => CartScreenCubit()..getCartProducts(),
          ),
          BlocProvider<CustomerOffersScreenCubit>(
            create: (context) => CustomerOffersScreenCubit(),
          ),
          BlocProvider<OrdersManagementCubit>(
            create: (context) => OrdersManagementCubit()..fetchOrders(),
          ),
        ],
        child: DevicePreview(
          enabled: !kReleaseMode,
          builder: (context) => const MyApp(),
        ),
      ),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (user == null) {
        print('User is currently signed out!');
      } else {
        print('User is signed in!');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocaleCubit, Locale>(
      builder: (context, locale) {
        return BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              builder: DevicePreview.appBuilder,
              theme: AppTheme.lightTheme.copyWith(
                textTheme: GoogleFonts.montserratTextTheme(
                  AppTheme.lightTheme.textTheme,
                ),
              ),
              darkTheme: AppTheme.darkTheme.copyWith(
                textTheme: GoogleFonts.montserratTextTheme(
                  AppTheme.darkTheme.textTheme,
                ),
              ),
              themeMode: themeMode,
              locale: locale,
              supportedLocales: context.supportedLocales,
              localizationsDelegates: context.localizationDelegates,
              onGenerateRoute: AppRouter.onGenerateRoute,
            );
          },
        );
      },
    );
  }
}
