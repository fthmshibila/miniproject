import 'package:flutter/material.dart';
import 'package:miniproject/core/utils/app_colors.dart';
import 'package:miniproject/core/utils/app_textstyle.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
 
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(top: 50, right: 24, left: 24),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back_ios, color: Appcolors.primary),
                  ),
                  Text('Profile', style: AppTextstyle.headingblack),
                ],
              ),
              SizedBox(height: 24),
              Center(
                child: CircleAvatar(
                  radius: 80,
                  backgroundImage: AssetImage(
                    'assets/images/profilehomepage.png',
                  ),
                ),
              ),
              SizedBox(height: 40),
              Row(
                children: [
                  Icon(
                    Icons.person_2_outlined,
                    color: Appcolors.primary,
                    size: 30,
                  ),
                  SizedBox(width: 30),
                  Text('Prabal', style: AppTextstyle.headinggrey),
                ],
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Icon(Icons.email, color: Appcolors.primary, size: 30),
                  SizedBox(width: 30),
                  Text('prabalp123@gmail.com', style: AppTextstyle.headinggrey),
                ],
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Icon(Icons.call, color: Appcolors.primary, size: 30),
                  SizedBox(width: 30),
                  Text('90214444000', style: AppTextstyle.headinggrey),
                ],
              ),
            ],
          ),
        ),
        
      ),
    );
  }
}
