import 'package:flutter/material.dart';
import 'package:miniproject/core/utils/app_colors.dart';
import 'package:miniproject/core/utils/app_textstyle.dart';
import 'package:miniproject/core/widgets/custom_button.dart';
import 'package:miniproject/homepage.dart';

class OfferDetails2Screen extends StatefulWidget {
  const OfferDetails2Screen({super.key});

  @override
  State<OfferDetails2Screen> createState() => _OfferDetailsScreenState();
}

class _OfferDetailsScreenState extends State<OfferDetails2Screen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.background,
      appBar: AppBar(backgroundColor: Appcolors.background),
      body: Padding(
        padding: const EdgeInsets.only(left: 24, right: 24),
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
                SizedBox(width: 6),
                Text('Offer Details', style: AppTextstyle.headingblack),
              ],
            ),
            SizedBox(height: 40),
            Image.asset(
              'assets/images/offerdetails.png',
              height: 279,
              width: double.infinity,
            ),
            SizedBox(height: 30),
            Text(
              'Use this code and get 40% off ',
              style: AppTextstyle.bodytextlargegrey,
            ),
            Text('on any Order', style: AppTextstyle.bodytextlargegrey),
            SizedBox(height: 14),
            Text(
              'Special  Promotion on your first order',
              style: AppTextstyle.bodytextlargegrey,
            ),
            Text(
              '*Offer End in 5 Days',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0XFF595A58),
              ),
            ),
            Padding(padding: EdgeInsetsGeometry.only(bottom: 62)),
            CustomButton(text: 'GET CODE NOW', onpressed: () {
               Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return HomeScreen ();
                    },
                  ),
                );
            }),
            Container(
              height: 21,
              width: 121,
              decoration: BoxDecoration(
                color: Color(0xff85FF8D),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  'Code : FIFTY50',
                  style: AppTextstyle.bodytextsmallblack,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
