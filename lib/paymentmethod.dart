import 'package:flutter/material.dart';
import 'package:miniproject/card_payment.dart';
import 'package:miniproject/core/utils/app_colors.dart';
import 'package:miniproject/core/utils/app_textstyle.dart';
import 'package:miniproject/core/widgets/custom_button.dart';

class PaymentmethodScreen extends StatefulWidget {
  const PaymentmethodScreen({super.key});

  @override
  State<PaymentmethodScreen> createState() => _PaymentmethodScreenState();
}

class _PaymentmethodScreenState extends State<PaymentmethodScreen> {
  List<String> images = [
    'assets/images/paypal.png',
    'assets/images/mastercard.png',
    'assets/images/visa.png',
    'assets/images/bank-vector-icon (1).png',
    'assets/images/UPI-Black 1 (1).png',
    'assets/images/cod.png',
  ];
  List<String> title = [
    'PayPal',
    'Master Card',
    'Visa',
    'Bank Transfer',
    'Upi',
    'Cash on Delivery',
  ];
  List<String> subtitle = [
    'Active Payment',
    'Not Active',
    'Active Payment',
    'Active Payment',
    'Active Payment',
    'Pay At Home',
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(left: 24, right: 24, top: 40),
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
                  Text('Payment Method', style: AppTextstyle.headingblack),
                ],
              ),
              SizedBox(height: 10),
              Text(
                'How Would You Like to Make Your Payment ?',
                style: AppTextstyle.bodytextsmall,
              ),
              SizedBox(height: 26),
              Row(
                children: [
                  Image.asset(
                    'assets/images/payment method.png',
                    height: 26,
                    width: 26,
                  ),
                  SizedBox(width: 20),
                  Text('Pay With Card', style: AppTextstyle.bodytextlargeblack),
                ],
              ),
              SizedBox(height: 24),
              Expanded(
                child: ListView.builder(
                  itemCount: images.length,
                  itemBuilder: (context, index) {
                    return Card(
                      child: ListTile(
                        leading: Image.asset(
                          images[index],
                          height: 24,
                          width: 20,
                        ),
                        title: Text(title[index]),
                        subtitle: Text(subtitle[index]),
                        trailing: IconButton(
                          onPressed: () {
                            if (index == 1) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return CardPaymentScreen();
                                  },
                                ),
                              );
                            }
                          },
                          icon: Icon(Icons.arrow_forward_ios, size: 20),
                        ),
                      ),
                    );
                  },
                ),
              ),

              CustomButton(text: 'Choose Payment Mehtod', onpressed: () {}),
              SizedBox(height: 66),
            ],
          ),
        ),
      ),
    );
  }
}
