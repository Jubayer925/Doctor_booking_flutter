import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';

import '../../../../assets_helper/app_colors.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../common_widgets/custom_appbar.dart';
import '../../../../helpers/ui_helpers.dart';

class ManageProfileScreen extends StatefulWidget {
  const ManageProfileScreen({super.key});

  @override
  State<ManageProfileScreen> createState() => _ManageProfileScreenState();
}

class _ManageProfileScreenState extends State<ManageProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: SafeArea(child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            UIHelper.verticalSpace(17.h),
            CustomAppbar(title: "Manage Profile"),
            SingleChildScrollView(
              child: Column(
                children: [
                  UIHelper.verticalSpace(30.h),
                  ListView.builder(
                      itemCount: 3,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 24),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                                color: AppColor.cFFFFFF,
                                borderRadius: BorderRadius.circular(10)
                            ),
                            child: Padding(padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,

                                children: [
                                  Image.asset(AppImages.avatar, height: 64.h, width: 64.w,),
                                  UIHelper.horizontalSpace(12.w),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Main Account",
                                        style: TextFontStyle.urbanist10W500.copyWith(
                                          fontSize: 14.sp,
                                          color: Color(0xff6A7283),
                                        ),
                                      ),
                                      UIHelper.verticalSpace(0.h),
                                      Text(
                                        "Isabella Oliveria",
                                        style: TextFontStyle.urbanist10W500.copyWith(
                                          fontSize: 16.sp,
                                          color: AppColor.c000000,
                                        ),
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                        );
                      }
                  ),

                  UIHelper.verticalSpace(24.h),
                  GestureDetector(
                    onTap: () {
                      NavigationService.navigateTo(Routes.clientAddFamilyScreen);
                    },
                    child: Container(
                      height: 44.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          color: Color(0xfff3f2f7),
                          border: Border.all(width: 0.5, color: AppColor.c000000)
                      ),

                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Add Family member",
                              style: TextFontStyle.urbanist10W600.copyWith(
                                fontSize: 14.sp,
                                color: AppColor.c000000,
                              ),
                            ),
                            UIHelper.horizontalSpace(24.w),
                            Image.asset(AppImages.plus, height: 18.h, width: 18.w,)
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        )
      )),
    );
  }
}
