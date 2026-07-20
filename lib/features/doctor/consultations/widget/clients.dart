import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../assets_helper/app_colors.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_image.dart';
import '../../../../helpers/ui_helpers.dart';

class Clients extends StatelessWidget {
  final String name;
  final String ageLocation;
  final String description;
  final String specialty;
  final String status;
  final String price;
  final String rating;
  final String avatarImage;

  const Clients({
    super.key,
    required this.name,
    required this.ageLocation,
    required this.description,
    required this.specialty,
    required this.status,
    required this.price,
    required this.rating,
    required this.avatarImage,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UIHelper.verticalSpace(12.h),
          Container(
            width: double.infinity,
            color: AppColor.cFFFFFF,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIHelper.verticalSpace(16.h),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          ClipOval(
                            child: Image.network(
                              avatarImage,
                              height: 48.h,
                              width: 48.w,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Icon(Icons.person, size: 48),
                            ),
                          ),
                          UIHelper.horizontalSpace(12.w),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name,
                                style: TextFontStyle.urbanist10W500.copyWith(fontSize: 12.sp, color: AppColor.c000000),
                              ),
                              UIHelper.verticalSpace(4.h),
                              Text(
                                ageLocation,
                                style: TextFontStyle.urbanist10W400.copyWith(fontSize: 10.sp, color: Color(0xff56555B)),
                              ),
                            ],
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Image.asset(AppImages.star, height: 12.h, width: 12.w),
                          UIHelper.horizontalSpace(6.w),
                          Text(
                            rating,
                            style: TextFontStyle.urbanist10W600.copyWith(fontSize: 12.sp, color: Color(0xffFF9133)),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                UIHelper.verticalSpace(16.h),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    description,
                    style: TextFontStyle.urbanist10W400.copyWith(fontSize: 10.sp, color: AppColor.c000000),
                  ),
                ),
                UIHelper.verticalSpace(16.h),
                Container(
                  height: 40.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    border: Border(
                      top: BorderSide(color: Color(0xffB396FC), width: 1),
                      bottom: BorderSide(color: Color(0xffB396FC), width: 1),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Center(
                            child: Text(
                              specialty,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextFontStyle.urbanist10W400.copyWith(fontSize: 10.sp, color: AppColor.c000000),
                            ),
                          ),
                        ),
                      ),
                      Container(height: double.infinity, width: 1, color: Color(0xffB396FC)),
                      Expanded(
                        child: Center(
                          child: Text(
                            status,
                            style: TextFontStyle.urbanist10W600.copyWith(fontSize: 10.sp, color: AppColor.c000000),
                          ),
                        ),
                      ),
                      Container(height: double.infinity, width: 1, color: Color(0xffB396FC)),
                      Expanded(
                        child: Center(
                          child: Text(
                            price,
                            style: TextFontStyle.urbanist10W600.copyWith(fontSize: 10.sp, color: AppColor.c000000),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
