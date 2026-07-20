import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/features/client/home/model/patients_home_model.dart';
import '../../../../assets_helper/app_colors.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_image.dart';
import '../../../../helpers/ui_helpers.dart';

class LookingForWidget extends StatefulWidget {
  final PatientsHomeModel data;
  final String title1;
  final String title2;
  final String title3;
  final String title4;
  final String title5;
  final String title6;

  const LookingForWidget({
    super.key,
    required this.title1,
    required this.title2,
    required this.title3,
    required this.title4,
    required this.title5,
    required this.title6,
    required this.data,
  });

  @override
  State<LookingForWidget> createState() => _LookingForWidgetState();
}

class _LookingForWidgetState extends State<LookingForWidget> {
  bool showAll = false;

  @override
  Widget build(BuildContext context) {
    final specialists = widget.data.data?.allSpecialists;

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
            Text(
              "I am looking for",
              style: TextFontStyle.urbanist10W500.copyWith(
                fontSize: 14.sp,
                color: AppColor.c071431,
              ),
            ),
            UIHelper.verticalSpace(16.h),

            /// 🔥 GridView for 6 items instead of 2 rows
            GridView.count(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              mainAxisSpacing: 16.h,
              crossAxisSpacing: 16.w,
              childAspectRatio: 0.8,
              children: List.generate(showAll==true ? specialists?.length ?? 0 : 6, (index) {
                return Column(
                  children: [
                    Container(
                      height: 64.h,
                      width: 64.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Color(0xfff3effe),
                        border: Border.all(width: 1, color: Color(0xff8D13FE))
                      ),
                      child: Center(
                        child: Image.asset(AppImages.specialistLogo, height: 26.h, width: 26.w,),
                      ),
                    ),
                    UIHelper.verticalSpace(12.h),
                    Text(
                      specialists?[index] ?? "",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextFontStyle.urbanist10W400.copyWith(
                        fontSize: 12.sp,
                        color: AppColor.c071431,
                      ),
                    ),
                  ],
                );
              }),
            ),

            UIHelper.verticalSpace(16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      showAll = !showAll;
                    });
                  },
                  child: Text(
                    showAll == false ? "All Specialist" : "Hide",
                    style: TextFontStyle.urbanist10W600.copyWith(
                      fontSize: 8.sp,
                      color: AppColor.c9735FE,
                    ),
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
    );
  }
}
