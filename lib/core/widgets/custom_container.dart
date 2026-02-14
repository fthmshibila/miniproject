import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {

  CustomContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Color(0xff8D8585),
        )
      ),
    );
  }
}