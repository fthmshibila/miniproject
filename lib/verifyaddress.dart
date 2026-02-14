import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:miniproject/core/utils/app_colors.dart';
import 'package:miniproject/core/utils/app_textstyle.dart';
import 'package:miniproject/core/widgets/custom_button.dart';
import 'package:miniproject/homepage.dart';

class VerifyaddressScreen extends StatefulWidget {
  const VerifyaddressScreen({super.key});

  @override
  State<VerifyaddressScreen> createState() => _AddnewaddressScreenState();
}

class _AddnewaddressScreenState extends State<VerifyaddressScreen> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(left: 24, right: 24, top: 40),
          child: DefaultTabController(
            length: 3,
            child: Builder(
              builder: (context) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(
                            Icons.arrow_back_ios,
                            color: Appcolors.primary,
                          ),
                        ),
                        Text(
                          'Add New Address',
                          style: AppTextstyle.headingblack,
                        ),
                      ],
                    ),
                    Image.asset(
                      'assets/images/addaddress.png',
                      height: 129,
                      width: 345,
                      fit: BoxFit.cover,
                    ),
                    SizedBox(height: 10),
                    Text('Address Type', style: AppTextstyle.bodytextlargegrey),
                    TabBar(
                      isScrollable: true,
                      tabAlignment: TabAlignment.start,
                      splashFactory: NoSplash.splashFactory,

                      onTap: (context) {
                        setState(() {});
                      },

                      labelColor: Colors.white,
                      labelStyle: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),

                      unselectedLabelColor: Colors.black,
                      indicator: BoxDecoration(
                        color: Color(0xFF919EDF),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      dividerColor: Colors.transparent,

                      tabs: [
                        Tab(
                          child: Container(
                            height: 41,
                            width: 105,
                            decoration: BoxDecoration(
                              color: DefaultTabController.of(context).index == 0
                                  ? Color(0xff919EDF)
                                  : Color(0xffDFDFDF),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(child: Text('House')),
                          ),
                        ),

                        Container(
                          height: 41,
                          width: 105,
                          decoration: BoxDecoration(
                            color: DefaultTabController.of(context).index == 1
                                ? Color(0xff919EDF)
                                : Color(0xffDFDFDF),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Tab(child: Center(child: Text('Office'))),
                        ),
                        Container(
                          height: 41,
                          width: 105,
                          decoration: BoxDecoration(
                            color: DefaultTabController.of(context).index == 2
                                ? Color(0xff919EDF)
                                : Color(0xffDFDFDF),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Tab(child: Center(child: Text('Others'))),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Expanded(
                      child: TabBarView(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Full Name',
                                style: AppTextstyle.bodytextlargegrey,
                              ),
                              SizedBox(height: 10),
                              TextFormField(
                                decoration: InputDecoration(
                                  hintText: 'Prabal Pratap Singh',
                                  hintStyle: AppTextstyle.hinttext,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                'House/Flat Number',
                                style: AppTextstyle.bodytextlargegrey,
                              ),
                              TextFormField(
                                decoration: InputDecoration(
                                  hintText: 'Flat No.10',
                                  hintStyle: AppTextstyle.hinttext,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Text('Flat No.10', style: AppTextstyle.bodytextlargegrey),
                              TextFormField(
                                decoration: InputDecoration(
                                  hintText: '14',
                                  hintStyle: AppTextstyle.hinttext,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                'Building Name',
                                style: AppTextstyle.bodytextlargegrey,
                              ),
                              TextFormField(
                                decoration: InputDecoration(
                                  hintText: 'Pratab building',
                                  hintStyle: AppTextstyle.hinttext,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                'Contact Number',
                                style: AppTextstyle.bodytextlargegrey,
                              ),
                              TextFormField(
                                decoration: InputDecoration(
                                  hintText: '9876543021',
                                  hintStyle: AppTextstyle.hinttext,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                              SizedBox(height: 30),
                              CustomButton(
                                text: 'Verify Address',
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
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
