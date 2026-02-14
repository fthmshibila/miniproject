import 'package:flutter/material.dart';
import 'package:miniproject/core/utils/app_textstyle.dart';
import 'package:miniproject/core/widgets/custom_button.dart';
import 'package:miniproject/core/widgets/custom_container.dart';
import 'package:miniproject/createpassword.dart';

class OtpverificationScreen extends StatefulWidget {
  const OtpverificationScreen({super.key});

  @override
  State<OtpverificationScreen> createState() => _OtpverificationScreenState();
}

class _OtpverificationScreenState extends State<OtpverificationScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xffF7F2F2),
        body: Padding(
          padding: const EdgeInsets.only(left: 25,right: 25,top: 25),
          child: Column(
            children: [
              SizedBox(height: 30),
              Center(
                child: Image.asset(
                  'assets/images/otp.png',
                  height: 267,
                  width: 345,
                ),
              ),
              SizedBox(height: 40),
              Center(
                child: Text(
                  'OTP Verification',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0XFF1C1B1F),
                  ),
                ),
              ),
              SizedBox(height: 12),
              Text(
                'Enter OTP send to Your email',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0XFF8D8585),
                ),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomContainer(),
                  SizedBox(width: 5,),
                  CustomContainer(),
                   SizedBox(width: 5,),
                  CustomContainer(),
                   SizedBox(width: 5,),
                  CustomContainer()
                ],
              ),
               SizedBox(height: 40,),
              CustomButton(
                text: 'Verify',
                onpressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return CreatepasswordScreen();
                      },
                    ),
                  );
                },
              ),
              //Text('Don’t received the OTP?',style: ),)
            ],
          ),
        ),
      ),
    );
  }
}
