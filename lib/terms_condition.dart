import 'package:flutter/material.dart';
import 'package:miniproject/core/utils/app_colors.dart';
import 'package:miniproject/core/utils/app_textstyle.dart';

class TermsCondition extends StatelessWidget {
  const TermsCondition({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Appcolors.background,
        appBar: AppBar(
          backgroundColor: Appcolors.background,
        ),
        body: Padding(
          padding: const EdgeInsets.only(left: 24,right: 24),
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
                      Text('Terms & Conditions', style: AppTextstyle.headingblack),
                ],
              ),
              SizedBox( height:28,),
              Text('Please read these and conditions carefully ',style: AppTextstyle.bodytextlargegrey,),
              Center(child: Text('before using this mobile application ',style: AppTextstyle.bodytextlargegrey,)),
              Text('to access certain features.',style: AppTextstyle.bodytextsmall,),
              Text('.You are responsible for maintaining the ',style: AppTextstyle.bodytextsmall,),
              Text(' confidentiality of your login credentials.',style: AppTextstyle.bodytextsmall,),
              Text('. The App is not responsible for any ',style: AppTextstyle.bodytextsmall,),
              Text('unauthorized access or activities on your ',style: AppTextstyle.bodytextsmall,),
              Center(child: Text('account.',style: AppTextstyle.bodytextsmall,)),
              Center(child: Text(' 4. Privacy Policy',style: AppTextstyle.bodytextsmall,)),
              Text('Privacy Policy. By using the App, you consent ',style: AppTextstyle.bodytextsmall,),
              Text('to the collection, storage, and use of your ',style: AppTextstyle.bodytextsmall,),
              Text('information as described in the Privacy  ',style: AppTextstyle.bodytextsmall,),
              Center(child: Text(' Policy. ',style: AppTextstyle.bodytextsmall,)),
              Text(' 5. Intellectual Property Rights ',style: AppTextstyle.bodytextsmall,),
              Text(' All content on the App, including but not  ',style: AppTextstyle.bodytextsmall,),
              Text('limited to text, graphics, logos, and software,   ',style: AppTextstyle.bodytextsmall,),
              Text('is owned by [Your Company Name] or its ',style: AppTextstyle.bodytextsmall,),
              Text(' icensors and is protected by intellectual ',style: AppTextstyle.bodytextsmall,),
              Text('property laws. You agree not to use this  ',style: AppTextstyle.bodytextsmall,),
              Text('content without prior written consent. ',style: AppTextstyle.bodytextsmall,),
              Text('6. Limitations of Liability  ',style: AppTextstyle.bodytextsmall,),
              Text('. The App is provided on an "as-is" and "as- ',style: AppTextstyle.bodytextsmall,),
              Text(' available" basis.',style: AppTextstyle.bodytextsmall,),
              Text('. [Your Company Name] is not liable for ',style: AppTextstyle.bodytextsmall,),
              Text(' any errors, interruptions, or losses ',style: AppTextstyle.bodytextsmall,),
              Text('resulting from your use of the App',style: AppTextstyle.bodytextsmall,),
              Text('. To the fullest extent permitted by law,  ',style: AppTextstyle.bodytextsmall,),
              Text('[Your Company Name] disclaims all ',style: AppTextstyle.bodytextsmall,),
              Text(' warranties, express or implied.',style: AppTextstyle.bodytextsmall,),
              Text(' 7. Termination',style: AppTextstyle.bodytextsmall,),






            ],
          ),
        ),
      ),
    );
  }
}