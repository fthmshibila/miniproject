import 'package:flutter/material.dart';
import 'package:miniproject/signin.dart';

class OnboardingScreen3 extends StatefulWidget {
  const OnboardingScreen3({super.key});

  @override
  State<OnboardingScreen3> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFfF7F2F2),
      appBar: AppBar(
        backgroundColor: Color(0xFfF7F2F2),
        actions: [
          TextButton(
            onPressed: () {},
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
            padding: const EdgeInsets.only(right: 24, left: 25),
            child: Column(
              children: [
                Center(
                  child: Image.asset(
                    'assets/images/onboarding3.png',
                    height: 292,
                    width: 291,
                  ),
                ),
                SizedBox(height: 20),
                Center(
                  child: Text(
                    'Happy Dishes With Great',
                    style: TextStyle(fontWeight: FontWeight.w900, fontSize: 24),
                  ),
                ),
                Center(
                  child: Text(
                    'Express Delivery',
                    style: TextStyle(fontWeight: FontWeight.w900, fontSize: 24),
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  'Fast And Easy Food Delivery From The Best ',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                ),
                Text(
                  ' Roads Near You',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 22),
                child: InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return SigninScreen();
                      },
                    ),
                  ),
                  child: Container(
                    height: 51,
                    width: 177,
                    child: Center(
                      child: Text(
                        'Continue',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Color(0xFFF79C1C),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
