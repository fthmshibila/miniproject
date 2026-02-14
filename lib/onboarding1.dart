import 'package:flutter/material.dart';
import 'package:miniproject/onboarding2.dart';
import 'package:miniproject/onboarding3.dart';

class OnboardingScreen1 extends StatefulWidget {
  const OnboardingScreen1({super.key});

  @override
  State<OnboardingScreen1> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen1> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xFFF7F2F2),
        appBar: AppBar(
          backgroundColor: Color(0xFFF7F2F2),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return OnboardingScreen3();
                    },
                  ),
                );
              },
              child: Text(
                'Skip',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF595A58),
                  fontSize: 16,
                  letterSpacing: 1,
                ),
              ),
            ),
          ],
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 35, right: 35),
              child: Column(
                children: [
                  Center(
                    child: Image.asset(
                      'assets/images/amico.png',
                      height: 292,
                      width: 291,
                    ),
                  ),
                  SizedBox(height: 30),
                  Text(
                    'Explore A World Of Flavors',
                    style: TextStyle(fontWeight: FontWeight.w900, fontSize: 24),
                  ),
                  SizedBox(height: 12),
                  Center(
                    child: Text(
                      'Enjoy Tasty Food To Never Miss Our  ',

                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  Text(
                    'Dishes With Healthy Meals',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 22),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return OnboardingScreen2();
                          },
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(),
                      child: Container(
                        width: 178,
                        height: 51,
                        child: Center(
                          child: Text(
                            'Next',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 24,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        decoration: BoxDecoration(
                          color: Color(0XFFF79C1C),
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
