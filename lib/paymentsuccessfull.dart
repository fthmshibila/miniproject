import 'package:flutter/material.dart';
import 'package:miniproject/core/utils/app_colors.dart';
import 'package:miniproject/core/utils/app_textstyle.dart';
import 'package:miniproject/core/widgets/custom_button.dart';
import 'package:miniproject/homepage.dart';

class Paymentsuccessfull extends StatelessWidget {
  const Paymentsuccessfull({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(backgroundColor: Appcolors.background),
        backgroundColor: Appcolors.background,
        body: Padding(
          padding: const EdgeInsets.only(left: 24, right: 24, top: 10),
          child: Column(
            children: [
              SizedBox(height: 40),
              Image.asset(
                'assets/images/paymentsuccessfull.png',
                height: 268,
                width: double.infinity,
              ),
              SizedBox(height: 30),
              Text('Payment Successful', style: AppTextstyle.headingblack),
              SizedBox(height: 18),
              Text(
                'Your Order Is Being Processed ',
                style: AppTextstyle.bodytextlargegrey,
              ),
              Text(
                'Please Check Your Notification, We  ',
                style: AppTextstyle.bodytextsmall,
              ),
              Text(
                'Just Sent You A Message.',
                style: AppTextstyle.bodytextsmall,
              ),
              SizedBox(height: 40),
              SizedBox(height: 20),
              CustomButton(
                text: 'Done',
                onpressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return HomeScreen();
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
