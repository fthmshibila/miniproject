import 'package:flutter/material.dart';

class OnboardingScreen1 extends StatefulWidget {
  const OnboardingScreen1({super.key});

  @override
  State<OnboardingScreen1> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [TextButton(onPressed: (){}, child: Text('Skip',style: TextStyle(color:Color(0xFF595A58,),fontWeight: FontWeight.w600,fontSize: 16,letterSpacing: 1,fontFamily: 'poppins' ),))],
      ),
      backgroundColor:Colors.white,
      body: Column(
        children: [
          Center(child: Image.asset('assets/images/onbording1.png',width: 324,height: 424,)),
          Text('')
        ],
      ),
    );
  }
}