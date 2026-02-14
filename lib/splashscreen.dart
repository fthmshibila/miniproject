import 'package:flutter/material.dart';
import 'package:miniproject/onboarding1.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double opacity = 0.0;
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 100), () {
      if (mounted) {
        setState(() {
          opacity = 1.0;
        });
      }
    });

    Future.delayed(const Duration(seconds: 3), () async {
      if (mounted) {
        await Navigator.pushNamed(context, '/onboarding');
        // Navigator.pushReplacement(
        //   context,
        //   MaterialPageRoute(
        //     builder: (context) {
        //       return OnboardingScreen1();
        //     },
        //   ),
        // );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xFFF79C1C),
        body: Center(
          child: AnimatedOpacity(
            opacity: opacity,
            duration: Duration(seconds: 4),
            child: Image.asset(
              'assets/images/splash.png',
              width: 291.5560607910156,
              height: 364,
            ),
          ),
        ),
      ),
    );
  }
}
