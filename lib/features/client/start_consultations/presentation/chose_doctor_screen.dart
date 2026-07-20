import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';

import '../../../../assets_helper/app_colors.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_image.dart';

class ChoseDoctorScreen extends StatefulWidget {
  const ChoseDoctorScreen({super.key});

  @override
  State<ChoseDoctorScreen> createState() => _ChoseDoctorScreenState();
}

class _ChoseDoctorScreenState extends State<ChoseDoctorScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: Column(
        children: [

          /// ================= search and appbar ======================= ///
          Stack(
            children: [
              Image.asset(AppImages.searchAppBar, height: 157.h, width: double.infinity, fit: BoxFit.fill,),
              Positioned(
                bottom: 24,left: 24,right: 24,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 44.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Color(0xFFF2E5FF),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        children: [
                          Icon(Icons.search, color: Colors.grey),
                          SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              controller: TextEditingController(),
                              decoration: InputDecoration(
                                hintText: 'Search for any Doctor',
                                border: InputBorder.none,
                                isCollapsed: true,
                              ),
                              style: TextStyle(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
                    UIHelper.verticalSpace(21.h),
                    Text(
                      "32 doctors found in Dental",
                      style: TextFontStyle.urbanist10W500.copyWith(
                        fontSize: 14,
                        color: AppColor.cFFFFFF,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
          UIHelper.verticalSpace(24.h),

          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: 3,
              itemBuilder: (context, index) {

                return Padding(padding: EdgeInsets.only(bottom: 16, left: 24, right: 24),
                  child: Container(
                  width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColor.cFFFFFF,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(padding: EdgeInsets.all(12), child: Column(
                      children: [
                        Row(
                          children: [
                            Column(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.asset(AppImages.doctorAvatar, height: 80.h, width: 64.w, fit: BoxFit.cover,),
                                ),
                                UIHelper.verticalSpace(6.h),
                                SizedBox(
                                  width: 64.w,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "15+ years",
                                        style: TextFontStyle.urbanist10W600.copyWith(
                                          fontSize: 10,
                                          color: AppColor.c071431,
                                        ),
                                      ),
                                      Text(
                                        "Experience",
                                        style: TextFontStyle.urbanist10W400.copyWith(
                                          fontSize: 8,
                                          color: AppColor.c071431,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            UIHelper.horizontalSpace(12.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Asst. Prof. Dr. Kevin Nestor",
                                  style: TextFontStyle.urbanist10W600.copyWith(
                                    fontSize: 14,
                                    color: AppColor.c071431,
                                  ),
                                ),
                                Text(
                                  "BDS, MS (Dentistry)",
                                  style: TextFontStyle.urbanist10W400.copyWith(
                                    fontSize: 10,
                                    color: AppColor.c071431,
                                  ),
                                ),
                                UIHelper.verticalSpace(6.h),
                                Text(
                                  "Dentistry",
                                  style: TextFontStyle.urbanist10W600.copyWith(
                                    fontSize: 8,
                                    color: AppColor.c9735FE,
                                  ),
                                ),
                                UIHelper.verticalSpace(6.h),
                                Row(
                                  children: [
                                    Image.asset(AppImages.starIcon, height: 12.h, width: 12.w,),
                                    UIHelper.horizontalSpace(4.w),
                                    Text(
                                      "5 (82)",
                                      style: TextFontStyle.urbanist10W600.copyWith(
                                        fontSize: 10,
                                        color: AppColor.c071431,
                                      ),
                                    ),
                                    UIHelper.horizontalSpace(16.w),
                                    Image.asset(AppImages.dutorIcon, height: 12.h, width: 12.w,),
                                    UIHelper.horizontalSpace(4.w),
                                    Text(
                                      "109 visits completed",
                                      style: TextFontStyle.urbanist10W400.copyWith(
                                        fontSize: 10,
                                        color: AppColor.c071431,
                                      ),
                                    ),
                                  ],
                                ),
                                UIHelper.verticalSpace(6.h),
                                Row(
                                  children: [
                                    Image.asset(AppImages.buildingIcon, height: 12.h, width: 12.w,),
                                    UIHelper.horizontalSpace(4.w),
                                    Text(
                                      "Dhaka medical college and hospital",
                                      style: TextFontStyle.urbanist10W600.copyWith(
                                        fontSize: 10,
                                        color: AppColor.c071431,
                                      ),
                                    ),
                                  ],
                                ),

                              ],
                            )
                          ],
                        ),
                        UIHelper.verticalSpace(6.h),
                        Container(
                          height: 1.h,
                          width: double.infinity,
                          color: Color(0xffE0D4FF),
                        ),
                        UIHelper.verticalSpace(6.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Per consultation",
                                  style: TextFontStyle.urbanist10W400.copyWith(
                                    fontSize: 8,
                                    color: AppColor.c071431,
                                  ),
                                ),
                                Text(
                                  "RS 65.00",
                                  style: TextFontStyle.urbanist10W600.copyWith(
                                    fontSize: 12,
                                    color: AppColor.c071431,
                                  ),
                                ),
                              ],
                            ),

                            Container(
                              height: 32.h,
                              width: 204.w,
                                decoration: ShapeDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment(0.50, 0.00),
                                    end: Alignment(0.50, 1.00),
                                    colors: [const Color(0xFFB396FC), const Color(0xFF8904FE)],
                                  ),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                                ),
                              child: Center(
                                child: Text(
                                  "Start Consultation",
                                  style: TextFontStyle.urbanist10W500.copyWith(
                                    fontSize: 14,
                                    color: AppColor.cFFFFFF,
                                  ),
                                ),
                              ),
                            )
                          ],
                        )

                      ],
                    ),),
                ),);
              },
            ),
          ),
        ],
      ),
    );
  }
}
