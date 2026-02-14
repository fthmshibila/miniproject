import 'package:flutter/material.dart';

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
        body: Column(
          children: [
            SizedBox(height: 30,),
            Center(child: Image.asset('assets/images/otp.png',height:267 ,width: 345,)),
            SizedBox(height: 40,),
            Center(child: Text('OTP Verification',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w600,color: Color(0XFF1C1B1F)),)),
            SizedBox(height: 12,),
            Text('Enter OTP send to Your email',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w600,color: Color(0XFF8D8585)),),
            SizedBox(height: 30,),
            Row(
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    borderRadius:BorderRadius.circular(10),
                  
                  ),
                )

            ],)
          ],
        ),
      ),

    );
  }
}