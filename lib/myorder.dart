import 'package:flutter/material.dart';
import 'package:miniproject/core/utils/app_colors.dart';
import 'package:miniproject/core/utils/app_textstyle.dart';

class MyorderScreen extends StatefulWidget {
  MyorderScreen({super.key});
  @override
  State<MyorderScreen> createState() => _MyorderScreenState();
}

class _MyorderScreenState extends State<MyorderScreen> {
  String selectedPayment = 'cash';
  String takeaway = 'delivery';

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Appcolors.background,
        appBar: AppBar(backgroundColor: Appcolors.background),
        body: Padding(
          padding: const EdgeInsets.only(left: 24, right: 24),
          child: DefaultTabController(
            length: 3,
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
                    Text('My Order', style: AppTextstyle.headingblack),
                  ],
                ),
                SizedBox(height: 26),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Color(0XFFDFDFDF),
                  ),

                  child: TabBar(
                    labelColor: Color(0XFFF79C1C),
                    unselectedLabelColor: Color(0XFF595A58),
                    dividerColor: Colors.transparent,
                    indicatorColor: Colors.transparent,
                    tabs: [
                      Tab(text: 'Active'),
                      Tab(text: 'Completed'),
                      Tab(text: 'Cancelled'),
                    ],
                  ),
                ),
                SizedBox(height: 26),
                Expanded(
                  child: TabBarView(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.all(8),
                            height: 121,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: Colors.grey.shade300,
                                width: 2,
                              ),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.asset(
                                  'assets/images/favourite1.png',
                                  height: 100,
                                  width: 146,
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsetsGeometry.only(
                                      left: 14,
                                      top: 9,
                                    ),
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Steak',
                                              style: AppTextstyle
                                                  .bodytextlargeblack,
                                            ),

                                            Row(
                                              children: [
                                                Image.asset(
                                                  'assets/images/favouritepaid.png',
                                                  height: 20,
                                                  width: 20,
                                                ),
                                                Text(
                                                  '230',
                                                  style: AppTextstyle
                                                      .bodytextlargeblack,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 10),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Slice Of Meat',
                                              style: AppTextstyle.bodytextsmall,
                                            ),
                                          ],
                                        ),
                                        SizedBox(height: 15),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            Icon(
                                              Icons.delete,
                                              color: Colors.red,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 20),
                          Center(
                            child: Text(
                              'Order Summary',
                              style: AppTextstyle.headingblack,
                            ),
                          ),
                          Divider(thickness: 1, color: Colors.black),
                          Text(
                            'Order ID',
                            style: AppTextstyle.bodytextlargeblack,
                          ),
                          Text(
                            '#96572584631455',
                            style: AppTextstyle.bodytextsmall,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Date & Time',
                            style: AppTextstyle.bodytextlargeblack,
                          ),
                          Text(
                            '4/2/2024   8:45PM',
                            style: AppTextstyle.bodytextsmall,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Estimated Delivery Time',
                            style: AppTextstyle.bodytextlargeblack,
                          ),
                          Text(
                            'Delivery Time    30Min ',
                            style: AppTextstyle.bodytextsmall,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Delivery Address',
                            style: AppTextstyle.bodytextlargeblack,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                ' Pick Your Address',
                                style: AppTextstyle.bodytextsmall,
                              ),
                              TextButton(
                                onPressed: () {},
                                child: Text(
                                  'Edit',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: Appcolors.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Center(
                            child: Text(
                              'Payment Metod',
                              style: AppTextstyle.headingblack,
                            ),
                          ),
                          Divider(thickness: 1, color: Colors.black),
                          SizedBox(height: 15),
                          Row(
                            children: [
                              InkWell(
                                onTap: () {
                                  setState(() {
                                    selectedPayment = 'cash';
                                  });
                                },
                                child: Container(
                                  height: 20,
                                  width: 20,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Appcolors.primary,
                                      width: 2,
                                    ),
                                    color: Colors.white,
                                  ),
                                  child: selectedPayment == "cash"
                                      ? Icon(
                                          Icons.check,
                                          size: 18,
                                          color: Appcolors.primary,
                                        )
                                      : null,
                                ),
                              ),

                              SizedBox(width: 5),
                              Text(
                                'Cash On Delivery',
                                style: AppTextstyle.bodytextsmall,
                              ),
                              Spacer(),
                              InkWell(
                                onTap: () {
                                  setState(() {
                                    selectedPayment = 'online';
                                  });
                                },
                                child: Container(
                                  height: 20,
                                  width: 20,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Appcolors.primary,
                                      width: 2,
                                    ),
                                    color: Colors.white,
                                  ),
                                  child: selectedPayment == "online"
                                      ? Icon(
                                          Icons.check,
                                          size: 18,
                                          color: Appcolors.primary,
                                        )
                                      : null,
                                ),
                              ),

                              SizedBox(width: 5),
                              Text(
                                'Online Payment',
                                style: AppTextstyle.bodytextsmall,
                              ),
                            ],
                          ),
                          SizedBox(height: 30),
                          Center(
                            child: Text(
                              'Deliver Method',
                              style: AppTextstyle.headingblack,
                            ),
                          ),
                          Divider(thickness: 1, color: Colors.black),
                          SizedBox(height: 15),
                          Row(
                            children: [
                              InkWell(
                                onTap: () => setState(() {
                                  takeaway = 'delivery';
                                }),
                                child: Container(
                                  height: 20,
                                  width: 20,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Appcolors.primary,
                                      width: 2,
                                    ),
                                  ),
                                  child: takeaway == 'delivery'
                                      ? Icon(
                                          Icons.check,
                                          color: Appcolors.primary,
                                          size: 18,
                                        )
                                      : null,
                                ),
                              ),
                              SizedBox(width: 5),
                              Text(
                                'Delivery',
                                style: AppTextstyle.bodytextsmall,
                              ),
                              Spacer(),
                              InkWell(
                                onTap: () => setState(() {
                                  takeaway = 'pickup';
                                }),
                                child: Container(
                                  height: 20,
                                  width: 20,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Appcolors.primary,
                                      width: 2,
                                    ),
                                  ),
                                  child: takeaway == 'pickup'
                                      ? Icon(
                                          Icons.check,
                                          size: 18,
                                          color: Appcolors.primary,
                                        )
                                      : null,
                                ),
                              ),
                              SizedBox(width: 5),
                              Text(
                                'Pick Up',
                                style: AppTextstyle.bodytextsmall,
                              ),
                            ],
                          ),
                        ],
                      ),
                      tabview2(),
                      Center(
                        child: Text(
                          'NO Orders',
                          style: AppTextstyle.headingblack,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget tabview2() {
  List<String> images = [
    'assets/images/favourite1.png',
    'assets/images/myorder.png',
    'assets/images/myorder.png',
  ];

  List<String> names = ['Steak', 'Popcorn', 'Popcorn'];
  List<String> subtitle = ['Slice Of Meat', 'Cooks Well', 'Cooks Well'];

  return ListView.builder(
    itemCount: images.length,
    itemBuilder: (context, index) {
      return Container(
        height: 121,
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: const Color(0xffFFD292),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                images[index],
                height: 100,
                width: 120,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          names[index],
                          style: AppTextstyle.bodytextlargeblack,
                        ),
                        Spacer(),
                        Image.asset(
                          'assets/images/favouritepaid.png',
                          height: 20,
                          width: 20,
                        ),

                        Text('230', style: AppTextstyle.bodytextlargeblack),
                      ],
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(subtitle[index], style: AppTextstyle.bodytextsmall),
                ],
              ),
            ),
            Align(
              alignment: AlignmentGeometry.bottomRight,
              child: Icon(Icons.check_circle, color: Colors.green, size: 26),
            ),
          ],
        ),
      );
    },
  );
}
