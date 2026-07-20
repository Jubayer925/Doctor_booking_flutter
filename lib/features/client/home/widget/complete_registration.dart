import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../assets_helper/app_colors.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_image.dart';
import '../../../../helpers/ui_helpers.dart';
import 'custom_progress_bar.dart';

class CompleteRegistration extends StatelessWidget {

  final dynamic img;
  final dynamic parcentage;
  final dynamic incompleteCount;
  final dynamic completeCount;
  final dynamic inCompleteDescription;
  final dynamic completeDescription;

  const CompleteRegistration({super.key,
    required this.img,
    required this.completeCount,
    required this.completeDescription,
    required this.incompleteCount,
    required this.inCompleteDescription,
    required this.parcentage
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {

      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
            color: AppColor.cFFFFFF,
            borderRadius: BorderRadius.circular(8)
        ),
        child: Padding(padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Complete Registration", style: TextFontStyle.urbanist10W500.copyWith(fontSize: 14.sp, color: AppColor.c071431,)),
                  Text(parcentage.toString(), style: TextFontStyle.urbanist10W600.copyWith(fontSize: 14.sp, color: AppColor.c9735FE,)),
                ],
              ),
              UIHelper.verticalSpace(16.h),
              Row(
                children: [
                  img,
                  UIHelper.horizontalSpace(12.w),
                  Expanded(child: CustomLinearProgressBar(percentage: parcentage))
                ],
              ),
              UIHelper.verticalSpace(16.h),
              Container(
                height: 1,
                width: double.infinity,
                color: Color(0xffEBECEF),
              ),
              UIHelper.verticalSpace(16.h),
              Text("Next steps", style: TextFontStyle.urbanist10W600.copyWith(fontSize: 12.sp, color: AppColor.c071431,)),
              UIHelper.verticalSpace(8.h),
              ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: incompleteCount,
                  itemBuilder: (context, index) {
                    return Row(
                      children: [
                        Image.asset(AppImages.cross, height: 10, width: 10,),
                        UIHelper.horizontalSpace(12.w),
                        Text(inCompleteDescription.toString(), style: TextFontStyle.urbanist10W400.copyWith(fontSize: 10.sp, color: AppColor.c071431,)),
                      ],
                    );
                  }
              ),

              UIHelper.verticalSpace(16.h),
              Text("Completed", style: TextFontStyle.urbanist10W600.copyWith(fontSize: 12.sp, color: AppColor.c071431,)),
              UIHelper.verticalSpace(8.h),
              ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: completeCount,
                  itemBuilder: (context, index) {
                    return Row(
                      children: [
                        Image.asset(AppImages.check, height: 10, width: 10,),
                        UIHelper.horizontalSpace(12.w),
                        Text(completeDescription.toString(), style: TextFontStyle.urbanist10W400.copyWith(fontSize: 10.sp, color: Color(0xff00BB1F),)),
                      ],
                    );
                  }
              ),
              UIHelper.verticalSpace(16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    "Complete Profile",
                    style: TextFontStyle.urbanist10W600.copyWith(
                      fontSize: 8.sp,
                      color: AppColor.c9735FE,
                    ),
                  ),
                  UIHelper.horizontalSpace(6.w),
                  Image.asset(
                    AppImages.arrowFill,
                    height: 8.h,
                    width: 8.w,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
