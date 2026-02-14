import 'package:flutter/material.dart';
import 'package:miniproject/signup.dart';

class VerifiedScreen extends StatefulWidget {
  const VerifiedScreen({super.key});

  @override
  State<VerifiedScreen> createState() => _VerifiedScreenState();
}

class _VerifiedScreenState extends State<VerifiedScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xFFF7F2F2),
        body: Padding(
          padding: const EdgeInsets.only(right: 25, left: 25,top: 25),
          child: Column(
            children: [
              SizedBox(height: 40),
              Center(
                child: Image.asset(
                  'assets/images/verified.png',
                  height: 267,
                  width: 345,
                ),
              ),
              SizedBox(height: 40,),
              Text('Verified',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w700),),
              SizedBox(height: 15,),
              Center(child: Text('Your Account has been ',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w600,color: Color(0xff8D8585)),)),
              Text('Verified Succesfuly',style: TextStyle(fontSize: 14,fontWeight: FontWeight.w600,color: Color(0xff8D8585)),),
             SizedBox(height: 40,),
              InkWell(
                 onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return SignupScreen();
                      },
                    ),
                  );
                },
                child: Container(
                    height: 49,
                    width: 350,
                    decoration: BoxDecoration(
                      color: Color(0xffF79C1C),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        'Done',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFFFFFFF),
                        ),
                      ),
                    ),
                  ),
              ),
              
            ],
          ),
        ),
      ),
    );
  }
}
