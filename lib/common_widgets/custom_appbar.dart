

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:weslley_brito/assets_helper/app_icons.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';

import '../assets_helper/app_colors.dart';
import '../assets_helper/app_fonts.dart';


class CustomAppbar extends StatelessWidget {
  final String title;
  const CustomAppbar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            NavigationService.goBack;
          },
            child: SvgPicture.asset(AppIcons.appBarArrow, height: 24.h, width: 24.w,)),
        UIHelper.horizontalSpace(12.w),
        Text(
          title,
          style: TextFontStyle.urbanist10W600.copyWith(
            fontSize: 16.sp,
            color: AppColor.c000000,
          ),
        )
      ],
    );
  }
}
