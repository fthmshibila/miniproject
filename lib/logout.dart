import 'package:flutter/material.dart';
import 'package:miniproject/core/utils/app_colors.dart';

class lastScreen extends StatelessWidget {
  const lastScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Appcolors.primary,
        body: Center(child: Image.asset('assets/images/applogo.png',height:340 ,width:291 ,)),
      ),
    );
  }
}
