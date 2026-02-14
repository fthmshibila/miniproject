import 'package:flutter/material.dart';
import 'package:miniproject/otpverfications.dart';


class CheckemailScreen extends StatelessWidget {
  const CheckemailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xffFFFFFF),
        body: Padding(
          padding: const EdgeInsets.only(left: 25, right: 25),
          child: Column(
            children: [
              SizedBox(height: 40),
              Center(
                child: Image.asset(
                  'assets/images/checkemail.png',
                  height: 267,
                  width: 345,
                ),
              ),
              SizedBox(height: 39),
              Center(
                child: Text(
                  'Check Your Email Address',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
              SizedBox(height: 15),
              Text(
                'We have send a password recover instrution to ',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0XFF8D8585),
                ),
              ),
              Center(
                child: Text(
                  'your email',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0XFF8D8585),
                  ),
                ),
              ),
              SizedBox(height: 40),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return OtpverificationScreen();
                      },
                    ),
                  );
                },
                child: Container(
                  height: 49,
                  width: 346,
                  decoration: BoxDecoration(
                    color: Color(0XFFF79C1C),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      'Open Your Email',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: Color(0XFFFFFFFF),
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 14),
              Text(
                'Skip i will confirm Later',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0XFF8D8585),
                ),
              ),
              SizedBox(height: 40),
              Text(
                'Do not receive the email? check your spam filter ',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0XFF8D8585),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Or',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0XFF8D8585),
                    ),
                  ),
                  SizedBox(width: 6),
                  Text(
                    'trying another email address',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0XFFF79C1C),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
