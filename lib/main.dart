import 'package:coach_app/models/products_model.dart';
import 'package:coach_app/utils/consts.dart';
import 'package:coach_app/views/auth/login_screen.dart';
import 'package:coach_app/views/auth/register_screen.dart';
import 'package:coach_app/views/detail/detail_screen.dart';
import 'package:coach_app/views/home/catalogue_screen.dart';
import 'package:coach_app/views/onboarding/onboarding_screen.dart';
import 'package:flutter/material.dart';
// pastikan path sesuai folder kamu

void main() {
  runApp(const CoachApp());
}

class CoachApp extends StatelessWidget {
  const CoachApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Coach App',
      theme: ThemeData(
        scaffoldBackgroundColor: primaryColor
      ),
      initialRoute: '/login',
      routes: {
         '/onboarding': (context) => OnboardingScreen(),
        '/login': (context) => LoginScreen(),
        '/register': (context) => RegisterScreen(),
        '/catalogue': (context)=> CatalogueScreen(),
              '/detail': (context) => DetailScreen(
          // ModalRoute adalah class yang wajib dipanggil ketika akan melakukan navigasi dengan membawa data
          product: ModalRoute.of(context)!.settings.arguments as ProductsModel,)
      },
    );
  }
}
