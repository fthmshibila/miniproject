import 'package:flutter/material.dart';
import 'package:miniproject/core/utils/app_colors.dart';

import 'package:miniproject/core/utils/app_textstyle.dart';
import 'package:miniproject/mycart.dart';

class LikeScreens extends StatefulWidget {
  LikeScreens({super.key});

  @override
  State<LikeScreens> createState() => _LikeScreensState();
}

class _LikeScreensState extends State<LikeScreens> {
  List<String> images = [
    "assets/images/favourite1.png",
    'assets/images/favourite2.png',
    'assets/images/favourite3.png',
  ];

  List<String> title = ['Steak', 'Shawarma', 'Steak'];

  List<String> subtitle = ['Slice Of Meat', 'Slice Of Meat', 'Slice Of Meat'];

  List<Widget> favicon = [
    Icon(Icons.favorite_border_outlined, color: Colors.red, size: 25),
    Icon(Icons.favorite_border_outlined, color: Colors.red, size: 25),
    Icon(Icons.favorite_border_outlined, color: Colors.red, size: 25),
  ];

  List<String> price = ['230', '230', '230'];

  List<String> dollarimage = [
    'assets/images/favouritepaid.png',
    'assets/images/favouritepaid.png',
    'assets/images/favouritepaid.png',
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Appcolors.background,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Appcolors.background),
        body: Padding(
          padding: const EdgeInsets.only(left: 25, right: 25, top: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Favorite', style: AppTextstyle.headingblack),
              Text(
                'Below is a part of yur Loved Plates',
                style: AppTextstyle.bodytextlargegrey,
              ),
              SizedBox(height: 30),
              Expanded(
                child: ListView.separated(
                  separatorBuilder: (context, index) => SizedBox(height: 16),
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    return InkWell(
                      
                      child: Container(
                        height: 121,
                        width: 345,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.grey.shade300,
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 8,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            
                            Padding(
                              padding: const EdgeInsets.only(right: 70),
                              child: ListTile(
                                leading: Image.asset(
                                  images[index],
                                  height: 400,
                                  width: 100,
                                  fit: BoxFit.cover,
                                ),
                                title: Text(
                                  title[index],
                                  style: AppTextstyle.bodytextlargeblack,
                                ),
                                subtitle: Text(
                                  subtitle[index],
                                  style: AppTextstyle.bodytextsmall,
                                ),
                              ),
                            ),
                      
                            
                            Positioned(
                              top: 15,
                              right: 15,
                              child: Row(
                                children: [
                                  Image.asset(
                                    dollarimage[index],
                                    height: 20,
                                    width: 20,
                                  ),
                                  SizedBox(width: 5),
                                  Text(
                                    price[index],
                                    style: AppTextstyle.bodytextsmall,
                                  ),
                                ],
                              ),
                            ),
                      
                            
                            Positioned(
                              bottom: 15,
                              right: 15,
                              child: favicon[index], 
                            ),
                          ],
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
/*Column(
                      children: [
                        Container(
                          height: 121,
                          width: 345,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.grey.shade300,
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 8,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Center(
                            child: ListTile(
                              leading: Image.asset(
                                images[index],
                                height: 400,
                                width: 100,
                                fit: BoxFit.cover,
                              ),
                              title: Text(
                                title[index],
                                style: AppTextstyle.bodytextlargeblack,
                              ),
                              subtitle: Text(
                                subtitle[index],
                                style: AppTextstyle.bodytextsmall,
                              ),
                              trailing: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Image.asset(
                                        dollarimage[index],
                                        height: 23,
                                        width: 23,
                                      ),
                                      Text(
                                        price[index],
                                        style: AppTextstyle.bodytextsmall,
                                      ),
                                    ],
                                  ),
                                  Spacer(),
                                 // SizedBox(height: 5),
                                  favicon[index],
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    );*/