import 'package:flutter/material.dart';
import 'package:miniproject/addnewaddress.dart';
import 'package:miniproject/core/utils/app_colors.dart';
import 'package:miniproject/core/utils/app_textstyle.dart';
import 'package:miniproject/core/widgets/custom_button.dart';
import 'package:miniproject/verifyaddress.dart';

class SelectaddresssScreen extends StatefulWidget {
  const SelectaddresssScreen({super.key});

  @override
  State<SelectaddresssScreen> createState() => _SelectaddressScreenState();
}

class _SelectaddressScreenState extends State<SelectaddresssScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(left: 24, right: 24, top: 40),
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
                  const SizedBox(width: 10),
                  Text('Address', style: AppTextstyle.headingblack),
                ],
              ),

              SizedBox(height: 27),

              TextFormField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xffE0E0E0),
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: const Icon(Icons.mic),
                  hintText: 'Search for your favourite, Food',
                  hintStyle: AppTextstyle.hinttext,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 18),

              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.black),
                ),
                child: Stack(
                  children: [
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            'assets/images/addaddress.png',
                            height: 120,
                            width: 120,
                            fit: BoxFit.cover,
                          ),
                        ),

                        SizedBox(width: 12),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'House',
                                style: AppTextstyle.bodytextlargeblack,
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Flat No.10 , 20th Floor ,',
                                style: AppTextstyle.bodytextsmall,
                              ),
                              Text(
                                'Pratap Building',
                                style: AppTextstyle.bodytextsmall,
                              ),
                              SizedBox(height: 16),

                              Align(
                                alignment: Alignment.bottomRight,
                                child: SizedBox(
                                  height: 36,
                                  width: 120,
                                  child: OutlinedButton(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) {
                                            return AddnewaddressScreen();
                                          },
                                        ),
                                      );
                                    },
                                    style: OutlinedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      side: BorderSide(color: Colors.black),
                                    ),
                                    child: Text(
                                      'Edit Address',
                                      style: TextStyle(
                                        color: Appcolors.primary,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    Positioned(
                      top: 4,
                      right: 4,
                      child: Icon(Icons.delete_outline, color: Colors.red),
                    ),
                  ],
                ),
              ),

              Spacer(),

              CustomButton(
                text: 'Select Address',
                onpressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return VerifyaddressScreen();
                      },
                    ),
                  );
                },
              ),
              SizedBox(height: 55),
            ],
          ),
        ),
      ),
    );
  }
}
