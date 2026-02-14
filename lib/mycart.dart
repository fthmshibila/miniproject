import 'package:flutter/material.dart';
import 'package:miniproject/core/utils/app_colors.dart';
import 'package:miniproject/core/utils/app_textstyle.dart';
import 'package:miniproject/core/widgets/custom_button.dart';

class MycartScreen extends StatefulWidget {
  const MycartScreen({super.key});

  @override
  State<MycartScreen> createState() => _MycartSCreenState();
}

class _MycartSCreenState extends State<MycartScreen> {
  int count = 1;
  int itemPrice = 230;
  int deliveryCharge = 50;
  int get subTotal => itemPrice * count;
  int get total => subTotal + deliveryCharge;
  
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(left: 24, right: 24, top: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('My Cart', style: AppTextstyle.headingblack),
              Text('Selected items', style: AppTextstyle.bodytextlargegrey),
              SizedBox(height: 24),
              Container(
                height: 287,
                width: 166,
                decoration: BoxDecoration(
                  color: Color(0xffF7F2F2),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300, width: 1),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        'assets/images/favourite1.png',
                        height: 100,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          'Sandwich',
                          style: AppTextstyle.bodytextlargeblack,
                        ),

                        Image.asset(
                          'assets/images/favouritepaid.png',
                          height: 20,
                          width: 20,
                        ),
                        Text(
                          '$itemPrice',
                          style: AppTextstyle.bodytextlargeblack,
                        ),
                      ],
                    ),
                    Text(
                      '   Grilled Slice ',
                      style: AppTextstyle.bodytextsmall,
                    ),
                    Text('       beef ', style: AppTextstyle.bodytextsmall),
                    SizedBox(height: 30),
                    Center(
                      child: Container(
                        height: 60,
                        width: 146,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  count--;
                                });
                              },
                              icon: Icon(
                                Icons.remove,
                                size: 30,
                                color: Appcolors.primary,
                              ),
                            ),
                            Text(
                              '$count',
                              style: TextStyle(
                                color: Color(0xffF79C1C),
                                fontSize: 25,
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  count++;
                                });
                              },
                              icon: Icon(
                                Icons.add,
                                size: 30,
                                color: Appcolors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Spacer(),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Subtotal', style: AppTextstyle.bodytextlargegrey),
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/favouritepaid.png',
                        height: 20,
                        width: 20,
                      ),
                      SizedBox(width: 6),
                      Text('$subTotal', style: AppTextstyle.bodytextlargeblack),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('deliveryCharge', style: AppTextstyle.bodytextsmall),
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/favouritepaid.png',
                        height: 20,
                        width: 20,
                      ),
                      SizedBox(width: 6),
                      Text('$deliveryCharge', style: AppTextstyle.bodytextlargeblack),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 26),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total', style: AppTextstyle.bodytextlargegrey),
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/favouritepaid.png',
                        height: 20,
                        width: 20,
                      ),
                      SizedBox(width: 6),
                      Text('$total', style: AppTextstyle.bodytextlargeblack),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 40),
              CustomButton(text: 'Check Out', onpressed: () {}),
              SizedBox(height: 50),
            ],
          ),
        ),
        
      ),
    );
  }
}
