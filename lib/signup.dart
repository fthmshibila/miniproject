import 'package:flutter/material.dart';
import 'package:miniproject/bottomnavigation.dart';
import 'package:miniproject/forgetscreen.dart';

import 'package:miniproject/homepage.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool obscuretext3 = false;
  bool obscuretext4 = false;
  bool obscuretext5 = false;
  bool obscuretext6 = false;
  bool selectorvalue = false;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xffF7F2F2),
        body: Padding(
          padding: const EdgeInsets.only(left: 24, right: 24),
          child: Column(
            children: [
              Center(
                child: Image.asset(
                  'assets/images/onboarding2.png',
                  width: 306.00006103515625,
                  height: 236.8173370361328,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Sign Up',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 15),
              TextFormField(
                obscureText: obscuretext3,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: Icon(Icons.email_outlined),
                  hintText: 'Full Name',
                  hintStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff595A58),
                  ),
                ),
              ),
              SizedBox(height: 13),
              TextFormField(
                obscureText: obscuretext4,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.lock_outlined),
                  hintText: 'Email',
                  hintStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff595A58),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        obscuretext4 = !obscuretext4;
                      });
                    },
                    icon: Icon(
                      obscuretext3
                          ? Icons.visibility_off_outlined
                          : Icons.visibility,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 13),
              TextFormField(
                obscureText: obscuretext5,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.lock_outlined),
                  hintText: 'Password',
                  hintStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff595A58),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        obscuretext5 = !obscuretext5;
                      });
                    },
                    icon: Icon(
                      obscuretext5
                          ? Icons.visibility_off_outlined
                          : Icons.visibility,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 13),
              TextFormField(
                obscureText: obscuretext6,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.lock_outlined),
                  hintText: 'Confirm Password',
                  hintStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff595A58),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        obscuretext6 = !obscuretext6;
                      });
                    },
                    icon: Icon(
                      obscuretext6
                          ? Icons.visibility_off_outlined
                          : Icons.visibility,
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Checkbox(
                    side: const BorderSide(
                      color: Color(0xff1C1B1F),
                      width: 1.5,
                    ),
                    fillColor: MaterialStateProperty.all(Colors.transparent),
                    checkColor: Color(0xff1C1B1F),
                    value: selectorvalue,
                    onChanged: (value) {
                      setState(() {
                        selectorvalue = value!;
                      });
                    },
                  ),
                  Expanded(
                    child: Text(
                      'Remember Password',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Color(0XFF1C1B1F),
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return Forgetscreen();
                          },
                        ),
                      );
                    },
                    child: Text(
                      'Forget Password ?',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0XFF8D8585),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 5),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return BottomnavigationScreen();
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
                      'Sign Up',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: Color(0XFFFFFFFF),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 23),
              Row(
                children: [
                  Expanded(child: Divider()),
                  Text(
                    'Or Login With',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xfff8D8585),
                    ),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/google.png',
                    height: 24,
                    width: 23.520000457763672,
                  ),
                  SizedBox(width: 20),
                  Image.asset(
                    'assets/images/facebook.png',
                    height: 24,
                    width: 24.146602630615234,
                  ),
                  SizedBox(width: 20),
                  Image.asset(
                    'assets/images/applelogo.png',
                    height: 24.000164031982422,
                    width: 19.550012588500977,
                  ),
                ],
              ),
              SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    ' Already have an account?',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0XFF1C1B1F),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return SignupScreen();
                          },
                        ),
                      );
                    },
                    child: Text(
                      'Sign in',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0XFF8D8585),
                      ),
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
