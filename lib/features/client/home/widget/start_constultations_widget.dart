import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../assets_helper/app_colors.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_image.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';

class StartConsultationsWidget extends StatelessWidget {
  const StartConsultationsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        NavigationService.navigateTo(Routes.consultationChoseScreen);
      },
      child: Container(
        width: double.infinity,
        height: 112.h,
        decoration: BoxDecoration(
          color: AppColor.cFFFFFF,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          children: [
            Image.asset(
              AppImages.doctorImg,
              width: 90.w,
              height: 135.h,
              fit: BoxFit.contain,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Start a consultations",
                      style: TextFontStyle.urbanist10W600.copyWith(
                        fontSize: 16.sp,
                        color: AppColor.c071431,
                      ),
                    ),
                    UIHelper.verticalSpace(7.h),
                    Text(
                      "Get started with a consultation for only RS 109.00, covers up to three sessions!",
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextFontStyle.urbanist10W400.copyWith(
                        fontSize: 10.sp,
                        color: AppColor.c071431,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          "Start consultations",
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
          ],
        ),
      ),
    );
  }
}
