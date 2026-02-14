import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:miniproject/core/utils/app_textstyle.dart';


class CustomButton extends StatelessWidget {

  final String text;
  final VoidCallback? onpressed;
  //final backgroundcolor;
  //final textcolor;
   CustomButton ({super.key ,required this.text,  required this.onpressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
 
      onTap:  onpressed,
      child: Container(
        height: 49,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xffF79C1C),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(child: Text(text,style:AppTextstyle.buttontext,)),
      ),
    );
  }
}