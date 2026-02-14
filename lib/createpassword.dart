

import 'package:flutter/material.dart';
import 'package:miniproject/verified.dart';

class CreatepasswordScreen extends StatefulWidget {
  const CreatepasswordScreen({super.key});

  @override
  State<CreatepasswordScreen> createState() => _CreatepasswordScreenState();
}

class _CreatepasswordScreenState extends State<CreatepasswordScreen> {
  @override
  bool obscuretext1 = false;
  bool obscuretext2 = false;
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Color(0xffF7F2F2),
        body: Padding(
          padding: const EdgeInsets.only(left: 25, right: 25, top: 20),
          child: Column(
            children: [
              SizedBox(height: 40),
              Center(
                child: Image.asset(
                  'assets/images/createpassword.png',
                  height: 267,
                  width: 345,
                ),
              ),
              SizedBox(height: 40),
              Center(
                child: Text(
                  'Create New Password',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Color(0xff1C1B1F),
                  ),
                ),
              ),
              SizedBox(height: 11),
              Text(
                'Make sure that two Passoword are ',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff8D8585),
                ),
              ),
              Text(
                'matched',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff8D8585),
                ),
              ),
              SizedBox(height: 34),
              TextFormField(
                obscureText: obscuretext1,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  prefixIcon: Icon(Icons.lock_clock_outlined),
                  hintText: 'New Password',
                  hintStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff595A58),
                  ),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        obscuretext1 = !obscuretext1;
                      });
                    },
                    icon: Icon(
                      obscuretext1
                          ? Icons.visibility_off_outlined
                          : Icons.visibility,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              TextFormField(
                obscureText: obscuretext2,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.lock_clock_outlined),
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
                        obscuretext2 = !obscuretext2;
                      });
                    },
                    icon: Icon(
                      obscuretext2
                          ? Icons.visibility_off_outlined
                          : Icons.visibility,
                    ),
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
                        return VerifiedScreen();
                      },
                    ),
                  );
                },
                child: InkWell(
                    onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return VerifiedScreen();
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
                        'Create',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFFFFFFF),
                        ),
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
