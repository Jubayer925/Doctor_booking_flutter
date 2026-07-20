import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/common_widgets/custom_appbar.dart';
import 'package:weslley_brito/features/client/profile/presentation/profile_screen.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';

import '../../../../assets_helper/app_icons.dart';


class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final String whatsappUrl = "https://api.whatsapp.com/send/?phone=5511912724004&text&type=phone_number&app_absent=0";

    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: SafeArea(child: Padding(padding: EdgeInsets.symmetric(horizontal: 24), child: Column(
        children: [
          UIHelper.verticalSpace(17.h),
          CustomAppbar(title: "Contact Us"),
          UIHelper.verticalSpace(56.h),

          ProfileItems(
            title: "Chat on WhatsApp",
            icon: AppIcons.whatsApp,
            onclick: () async {
                final Uri url = Uri.parse(whatsappUrl);
                if (await canLaunchUrl(url)) {
              await launchUrl(url, mode: LaunchMode.externalApplication);
              } else {
              ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Could not open WhatsApp')),
              );
              }
            },
          ),
          Container(
            height: 1,
            width: double.infinity,
            color: Color(0xffE0E0E0),
          ),
          ProfileItems(
            title: "Email",
            icon: AppIcons.mail,
            onclick: () {

            },
          ),
        ],
      ),)),
    );
  }
}
