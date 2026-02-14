import 'package:flutter/material.dart';
import 'package:miniproject/core/utils/app_colors.dart';
import 'package:miniproject/core/utils/app_textstyle.dart';

class Searchscreen extends StatelessWidget {
  const Searchscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Appcolors.background),
      backgroundColor: Appcolors.background,
      body: Padding(
        padding: const EdgeInsets.only(left: 24, right: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Search', style: AppTextstyle.headingblack),
            SizedBox(height: 20,),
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
          ],
        ),
      ),
    );
  }
}
