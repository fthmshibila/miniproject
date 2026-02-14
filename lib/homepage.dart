import 'package:flutter/material.dart';
import 'package:miniproject/LikeScreens.dart';
import 'package:miniproject/core/utils/app_colors.dart';
import 'package:miniproject/core/utils/app_textstyle.dart';
import 'package:miniproject/logout.dart';
import 'package:miniproject/myorder.dart';
import 'package:miniproject/offer_details1.dart';
import 'package:miniproject/paymentmethod.dart';
import 'package:miniproject/profile.dart';
import 'package:miniproject/selectaddresss.dart';
import 'package:miniproject/settings.dart';
import 'package:miniproject/support.dart';
import 'package:miniproject/terms_condition.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> images = [
    "assets/images/homepage1.png",
    "assets/images/homepage2.png",
    "assets/images/homepage3.png",
  ];
  List<String> names = ["Burger", "Lunch", 'Dinner'];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        drawer: Drawer(
          child: ListView(
            children: [
              Align(
                alignment: AlignmentGeometry.topLeft,
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.close, color: Appcolors.primary, size: 30),
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: DrawerHeader(
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: AssetImage(
                          'assets/images/profilehomepage.png',
                        ),
                      ),
                      Text('Prabal', style: AppTextstyle.bodytextlargeblack),
                      Text(
                        'prabalp123@gmail.com',
                        style: AppTextstyle.bodytextsmall,
                      ),
                    ],
                  ),
                ),
              ),
              ListTile(
                leading: Icon(Icons.person_2),
                title: Text('Profile'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return ProfileScreen();
                      },
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.location_on),
                title: Text('Address'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return SelectaddresssScreen();
                      },
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.notification_important),
                title: Text('Notification'),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.monetization_on),
                title: Text('Payment'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return PaymentmethodScreen();
                      },
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.shopping_cart),
                title: Text('Order'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return MyorderScreen();
                      },
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.favorite),
                title: Text('Favourite'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return LikeScreens();
                      },
                    ),
                  );
                },
              ),
              ListTile(
                leading: Image.asset(
                  'assets/images/comedy_mask.png',
                  height: 16,
                  width: 16,
                  fit: BoxFit.cover,
                ),
                title: Text('offer'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return OfferDetailsScreen();
                      },
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.info_outline),
                title: Text('Support'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return SupportScreen();
                      },
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.settings),
                title: Text('Settings'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return SettingsScreen();
                      },
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.description_outlined),
                title: Text('Terms  Conditions'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return TermsCondition();
                      },
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.logout),
                title: Text('Logout'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return lastScreen();
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        backgroundColor: Appcolors.background,

        appBar: AppBar(
          backgroundColor: Appcolors.background,

          actions: [
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return ProfileScreen();
                    },
                  ),
                );
              },
              child: CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage(
                  'assets/images/profilehomepage.png',
                ),
              ),
            ),
            SizedBox(width: 10),

            Icon(Icons.notifications_outlined, size: 30),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.only(left: 24, right: 24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good Morning , Prabal',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff595A58),
                  ),
                ),
                SizedBox(height: 10),
                TextFormField(
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Color(0xffDCDCDC),
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Search for your favourite,Food',
                    hintStyle: AppTextstyle.hinttext,
                    suffixIcon: Icon(Icons.mic),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Container(
                  height: 183,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Appcolors.primary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Get up to',
                                style: AppTextstyle.bodytextlargewhite,
                              ),
                              Text(
                                '25% Off On',
                                style: AppTextstyle.bodytextlargewhite,
                              ),
                              Text(
                                'All Food Orders',
                                style: AppTextstyle.bodytextlargewhite,
                              ),
                              SizedBox(height: 10),
                              Container(
                                height: 40,
                                width: 151,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                  child: Text(
                                    'Order now',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0XFFF79C1C),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      ClipRRect(
                        borderRadius: BorderRadiusGeometry.only(
                          topLeft: Radius.circular(10),
                          bottomRight: Radius.circular(10),
                        ),
                        child: Image.asset(
                          'assets/images/homepage.png',
                          height: 180,
                          width: 170,
                          fit: BoxFit.fill,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Categories', style: AppTextstyle.bodytextlargeblack),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'See all',
                        style: AppTextstyle.bodytextsmallblack,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                SizedBox(
                  height: 190,
                  width: double.infinity,
                  child: ListView.separated(
                    separatorBuilder: (context, index) => SizedBox(width: 8),
                    itemCount: images.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          Container(
                            height: 124,
                            width: 123,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Image.asset(images[index], fit: BoxFit.fill),
                          ),
                          SizedBox(height: 8),
                          Container(
                            height: 37,
                            width: 89,
                            decoration: BoxDecoration(
                              color: Color(0XFFEBEBEB),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Text(
                                names[index],
                                style: AppTextstyle.bodytextsmallblack,
                              ),
                            ),
                          ),
                          SizedBox(height: 12),
                        ],
                      );
                    },
                  ),
                ),
                Text('New Launch', style: AppTextstyle.bodytextlargeblack),
                SizedBox(height: 30),
                ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(10),
                  child: Image.asset(
                    'assets/images/homepage4.jpg',
                    height: 170,
                    width: double.infinity,
                    fit: BoxFit.cover,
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
