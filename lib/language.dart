import 'package:flutter/material.dart';
import 'package:miniproject/core/utils/app_colors.dart';
import 'package:miniproject/core/utils/app_textstyle.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  int selectindex=1;
  List<String> flags = [
    'assets/images/uk.png',
    'assets/images/us.png',
    'assets/images/india.png',
    'assets/images/arabic.png',
    'assets/images/french.png',
    'assets/images/germen.png',
    'assets/images/spanish.png',
    'assets/images/spanish.png',
    
  ];
  List<String> name = [
    'English (UK)',
    'English (Us)',
    'India',
    'Arabic',
    'French',
    'Germen',
    'Spanish',
    'Spanish',
   
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Appcolors.background,
        appBar: AppBar(backgroundColor: Appcolors.background),
        body: Padding(
          padding: const EdgeInsets.only(left: 24, right: 24),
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
                  Text('Setting', style: AppTextstyle.headingblack),
                ],
              ),
              SizedBox(height: 18),
              TextFormField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xffE0E0E0),
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: const Icon(Icons.mic),
                  hintText: 'Search for your Language',
                  hintStyle: AppTextstyle.hinttext,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: flags.length,
                  itemBuilder: (context, index) {
                    return Container(
                      height: 64,
                     width: double.infinity,
                     margin: EdgeInsets.only(bottom: 12),
                     decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                       color: Colors.grey.shade300,
                       width: 2,
                      )
                     ),
                     child: ListTile(
                      leading: Image.asset(flags[index],height: 30,width: 40,fit: BoxFit.contain,),
                      title: Text(name[index],style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500,color: Colors.black),),
                      trailing:Icon(Icons.check,color: selectindex==index?Colors.green:Colors.blueGrey,size: 30,)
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
