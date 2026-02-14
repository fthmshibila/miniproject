import 'package:flutter/material.dart';
import 'package:miniproject/bottomnavigation.dart';
import 'package:miniproject/forgetscreen.dart';
import 'package:miniproject/signup.dart';

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  bool selectorvalue = false;
  bool isobscuretext = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xFFF7F2F2),
        body: Padding(
          padding: const EdgeInsets.only(right: 20, left: 20),
          child: Column(
            children: [
              Center(
                child: Image.asset(
                  'assets/images/Signin.png',
                  height: 267,
                  width: 345,
                ),
              ),
              SizedBox(height: 40),
              Text(
                'Sign in',
                style: TextStyle(
                  color: Color(0xff1C1B1F),
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Poppins'
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                decoration: InputDecoration(
                  prefixIcon: Icon(
                    Icons.email_outlined,
                    color: Color(0xff595A58),
                  ),
                  hintText: 'Enter your name',
                  hintStyle: TextStyle(color: Color(0xff595A58)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                obscureText: isobscuretext,
                decoration: InputDecoration(
                  prefixIcon: Icon(
                    Icons.lock_outlined,
                    color: Color(0xff595A58),
                  ),
                  hintText: 'Password',
                  hintStyle: TextStyle(color: Color(0xff595A58)),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isobscuretext = !isobscuretext;
                      });
                    },
                    icon: Icon(
                      isobscuretext
                          ? Icons.visibility_off_outlined
                          : Icons.visibility,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Checkbox(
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
              SizedBox(height: 32),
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
                      'Sign in',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: Color(0XFFFFFFFF),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 32),
              Row(
                children: [
                  Expanded(child: Divider()),
                  SizedBox(width: 40),
                  Expanded(child: Divider()),
                  //SizedBox(height: 10,),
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
                    'Don’t have an account ',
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
                      'Signup',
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
