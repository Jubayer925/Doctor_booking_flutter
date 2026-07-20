import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../assets_helper/app_colors.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_image.dart';
import '../../../../helpers/ui_helpers.dart';

class ApprovedContainer extends StatelessWidget {
  const ApprovedContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: AppColor.cFFFFFF,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Verification Status",
                  style: TextFontStyle.urbanist10W500.copyWith(fontSize: 14.sp, color: AppColor.c000000),
                ),
                Row(
                  children: [
                    Image.asset(AppImages.verified, height: 18.h, width: 18.w,),
                    UIHelper.horizontalSpace(8.w),
                    Text(
                      "Verified",
                      style: TextFontStyle.urbanist10W600.copyWith(fontSize: 12.sp, color: Color(0xff1CBC00)),
                    )
                  ],
                )
              ],
            ),
            UIHelper.verticalSpace(16.h),
            Text(
              "You are verified now and  and can start responding to consultation",
              style: TextFontStyle.urbanist10W400.copyWith(fontSize: 10.sp, color: Color(0xff4A4A4E)),
            ),
            UIHelper.verticalSpace(16.h),
            Container(
              height: 1, width: double.infinity,
              color: Color(0xffDFE0E4),
            ),
            UIHelper.verticalSpace(16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "Start Consultation",
                  style: TextFontStyle.urbanist10W600.copyWith(fontSize: 12.sp, color: Color(0xffA858FD)),
                ),
                UIHelper.horizontalSpace(7.w),
                Icon(Icons.arrow_forward_ios_outlined, color: Color(0xffA858FD),size: 18,)
              ],
            )
          ],
        ),
      ),
    );
  }
}
