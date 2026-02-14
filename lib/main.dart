import 'package:flutter/material.dart';
import 'package:miniproject/addnewaddress.dart';
import 'package:miniproject/bottomnavigation.dart';
import 'package:miniproject/card_payment.dart';
import 'package:miniproject/checkemail.dart';
import 'package:miniproject/confirmpayment.dart';
import 'package:miniproject/createpassword.dart';
import 'package:miniproject/LikeScreens.dart';
import 'package:miniproject/forgetscreen.dart';
import 'package:miniproject/homepage.dart';
import 'package:miniproject/language.dart';
import 'package:miniproject/logout.dart';
import 'package:miniproject/mycart.dart';
import 'package:miniproject/myorder.dart';
import 'package:miniproject/offer_details1.dart';
import 'package:miniproject/offer_details2.dart';
import 'package:miniproject/otpverfications.dart';
import 'package:miniproject/paymentmethod.dart';
import 'package:miniproject/paymentsuccessfull.dart';
import 'package:miniproject/paynow.dart';
import 'package:miniproject/profile.dart';
import 'package:miniproject/searchscreen.dart';

import 'package:miniproject/selectaddresss.dart';
import 'package:miniproject/settings.dart';

import 'package:miniproject/signin.dart';
import 'package:miniproject/onboarding1.dart';
import 'package:miniproject/onboarding2.dart';
import 'package:miniproject/onboarding3.dart';
import 'package:miniproject/signup.dart';

import 'package:miniproject/splashscreen.dart';
import 'package:miniproject/support.dart';
import 'package:miniproject/terms_condition.dart';
import 'package:miniproject/verified.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) {
          return SplashScreen();
        },
        '/onboarding': (context) {
          return OnboardingScreen1();
        },
      },
      debugShowCheckedModeBanner: false,
      title: 'MY MINI PROJECT',
      theme: ThemeData(
        // appBarTheme: AppBarTheme(
        //   iconTheme: IconThemeData(
        //     color: Colors.transparent
        //   ),
        // )
      ),
      //home: HomeScreen(),
    );
  }
}
