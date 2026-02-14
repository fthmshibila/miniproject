import 'package:flutter/material.dart';
import 'package:miniproject/core/utils/app_colors.dart';
import 'package:miniproject/core/utils/app_textstyle.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  bool isselected = true;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Appcolors.background,
        appBar: AppBar(backgroundColor: Appcolors.background),
        body: Padding(
          padding: const EdgeInsets.only(left: 24, right: 24),
          child: ListView(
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
              SizedBox(height: 18),
              TextFormField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xffE0E0E0),
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: const Icon(Icons.mic),
                  hintText: 'Search for your Support',
                  hintStyle: AppTextstyle.hinttext,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 15,),
              Expanded(
                child: GridView(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.65,
                  ),
                  children: [ 
                    buildgrid(isselected: true),
                    buildgrid(isselected: false),
                    buildgrid(isselected: false),
                    buildgrid(isselected: true),
                  ],
                ),
              ),
               SizedBox(height: 10),
              Text('Frequently Asked Questions',style: AppTextstyle.bodytextlargeblack,),
              SizedBox(height: 15),
              Container(
                padding: EdgeInsets.all(8),
                 height: 64,
                  width: double.infinity,
                 decoration: BoxDecoration(
                   color: Colors.white,
                   border: Border.all(
                    color: Colors.black,
                    width: 1
                   )
                 ),
                   child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
              
                         Text('What is this app for?',style: AppTextstyle.bodytextsmallblack,),
                         Icon(Icons.arrow_drop_down_outlined,size: 50,)
               ],
          ),
        ),
         SizedBox(height: 15),
           Container(
                padding: EdgeInsets.all(8),
                 height: 64,
                  width: double.infinity,
                 decoration: BoxDecoration(
                   color: Colors.white,
                   border: Border.all(
                    color: Colors.black,
                    width: 1
                   )
                 ),
                   child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
              
                         Text('What kind of food is available?',style: AppTextstyle.bodytextsmallblack,),
                         Icon(Icons.arrow_drop_down_outlined,size: 50,)
               ],
          ),
        ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget buildgrid({bool isselected = true}) {
  return Container(
    height: 237,
    width: 165,
    decoration: BoxDecoration(
      color: isselected ? Color(0xffFDE2BB) : Colors.white,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset('assets/images/rocketyellow.png', height: 150),
        SizedBox(height: 15,),
        Text('Get Start', style: AppTextstyle.bodytextlargeblack),
         SizedBox(height: 15,),
        Text('Get More Info ', style: AppTextstyle.bodytextlargegrey),
        Text('about app ', style: AppTextstyle.bodytextlargegrey),
        
        
      ],
    ),
  );
}
