import 'package:flutter/material.dart';
import 'package:miniproject/core/utils/app_colors.dart';
import 'package:miniproject/core/utils/app_textstyle.dart';
import 'package:miniproject/language.dart';

class SettingsScreen extends StatefulWidget {
  SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  List<String> icons = [
    'assets/images/settings1.png',
    'assets/images/settings2.png',
    'assets/images/settings3.png',
    'assets/images/settings4.png',
    'assets/images/settings5.png',
    'assets/images/settings6.png',
  ];

  List<String> names = [
    "Change Password",
    "Language",
    'Notification',
    "Dark Mode",
    "Rate App",
    "Delete Account",
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Appcolors.background,
        appBar: AppBar(
          // automaticallyImplyLeading: false,
          backgroundColor: Appcolors.background),
        body: Padding(
          padding: const EdgeInsets.only(right: 24, left: 24),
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
                  Text('Settings', style: AppTextstyle.headingblack),
                ],
              ),
              Padding(padding: EdgeInsetsGeometry.only(bottom: 60)),
              Expanded(
                child: ListView.builder(
                  itemCount: icons.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.only(bottom: 12),
                      height: 64,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                      ),
                      child: ListTile(
                        leading: Image.asset(
                          icons[index],
                          height: 20,
                          width: 20,
                          color: Color(0xff1C1B1F),
                        ),
                        title: Text(
                          names[index],
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Color(0xff1C1B1F),
                          ),
                        ),
                        trailing: InkWell(
                          onTap: () {
                            if (index==1) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return LanguageScreen();
                                  },
                                ),
                              );
                            }
                          },
                          child: buildTrailing(index),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget buildTrailing(int index) {
  if (index == 1) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: const Color(0xffDCDCDC),
          ),
          child: Text('English', style: AppTextstyle.bodytextsmall),
        ),
        Icon(Icons.chevron_right, size: 30),
      ],
    );
  }
  if (index == 2 || index == 3) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: 6, horizontal: 15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Color(0xffDCDCDC),
          ),
          child: Text(
            index == 2 ? 'on' : 'off',
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ),
        Icon(Icons.chevron_right, size: 30),
      ],
    );
  }

  return Icon(Icons.chevron_right, size: 30);
}
