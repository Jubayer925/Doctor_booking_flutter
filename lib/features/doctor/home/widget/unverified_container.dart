import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../assets_helper/app_colors.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_image.dart';
import '../../../../helpers/ui_helpers.dart';

class UnverifiedContainer extends StatefulWidget {

  final List pending;

  const UnverifiedContainer({super.key, required this.pending});

  @override
  State<UnverifiedContainer> createState() => _UnverifiedContainerState();
}

class _UnverifiedContainerState extends State<UnverifiedContainer> {
  
  bool show = true;
  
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
                    Image.asset(AppImages.unverified, height: 18.h, width: 18.w,),
                    UIHelper.horizontalSpace(8.w),
                    Text(
                      "Unverified",
                      style: TextFontStyle.urbanist10W600.copyWith(fontSize: 12.sp, color: Color(0xffCF1F1F)),
                    )
                  ],
                )
              ],
            ),
            UIHelper.verticalSpace(16.h),
            Text(
              "Complete the steps below to start receiving consultations. Your profile will be verified shortly after a quick review.",
              maxLines: 2,
              style: TextFontStyle.urbanist10W400.copyWith(fontSize: 10.sp, color: Color(0xff4A4A4E)),
            ),
            UIHelper.verticalSpace(16.h),
            Container(
              height: 1, width: double.infinity,
              color: Color(0xffDFE0E4),
            ),
            UIHelper.verticalSpace(16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Pending",
                  style: TextFontStyle.urbanist10W600.copyWith(fontSize: 12.sp, color: AppColor.c000000),
                ),
                show == false ?
                    GestureDetector(child: Icon(Icons.keyboard_arrow_down_outlined, size: 24,), onTap: () {
                      setState(() {
                        show = true;
                      });
                    },)
                    : GestureDetector(child: Icon(Icons.keyboard_arrow_up_outlined, size: 24,), onTap: () {
                  setState(() {
                    show = false;
                  });
                },)
              ],
            ),


            show == true ?
            ListView.builder(
              //padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: widget.pending.length,
                itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Icon(Icons.circle, size: 6,),
                            UIHelper.horizontalSpace(18.w),
                            Expanded(
                              child: Text(
                                widget.pending[index].toString(),
                                maxLines: 2,
                                style: TextFontStyle.urbanist10W400.copyWith(fontSize: 14.sp, color: AppColor.c000000),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.keyboard_arrow_right_outlined, size: 18,)
                    ],
                  ),
                );
                }
            )
                : SizedBox(height: 0,)

          ],
        ),
      ),
    );
  }
}
