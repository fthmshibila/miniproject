import 'package:flutter/material.dart';
import 'package:miniproject/core/utils/app_colors.dart';
import 'package:miniproject/core/utils/app_textstyle.dart';
import 'package:miniproject/core/widgets/custom_button.dart';
import 'package:miniproject/paymentsuccessfull.dart';

class Confirmpayment extends StatefulWidget {
  const Confirmpayment({super.key});

  @override
  State<Confirmpayment> createState() => _ConfirmpaymentState();
}

class _ConfirmpaymentState extends State<Confirmpayment> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.background,
      appBar: AppBar(backgroundColor: Appcolors.background),
      body: Padding(
        padding: const EdgeInsets.only(left: 24, right: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back_ios, color: Appcolors.primary),
                ),
                SizedBox(width: 6),
                Text('Payment Method', style: AppTextstyle.headingblack),
              ],
            ),

            SizedBox(height: 20),
            Image.asset(
              'assets/images/creditcard.png',
              height: 173,
              width: double.infinity,
            ),
            SizedBox(height: 26),
            Row(
              children: [
                Text(
                  'Card Holder Name:',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                Text(
                  'Prabal Pratap Singh',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            SizedBox(height: 15),
            Row(
              children: [
                Text(
                  'Card Number:',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                Text(
                  '5296 7820 4820 9637',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            SizedBox(height: 40),
            CustomButton(
              text: 'Pay Now',
              onpressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return Paymentsuccessfull();
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
