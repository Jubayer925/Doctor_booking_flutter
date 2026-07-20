import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/common_widgets/custom_appbar.dart';
import 'package:weslley_brito/features/client/profile/presentation/faq_details_screen.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';

import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_image.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: SafeArea(child: Padding(padding: EdgeInsets.symmetric(horizontal: 24), child: Column(
        children: [
          UIHelper.verticalSpace(17.h),
          CustomAppbar(title: "FAQs"),
          UIHelper.verticalSpace(46.h),

          ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: 4,
              shrinkWrap: true,
              itemBuilder: (context, index) {

              return Padding(
                padding: const EdgeInsets.only(top: 24),
                child: Column(
                  children: [
                    GestureDetector(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              "Can we do surgeries through the application",
                              style: TextFontStyle.urbanist10W400
                                  .copyWith(fontSize: 16.sp, color: AppColor.c000000),
                            ),
                          ),
                          Image.asset(
                            AppImages.rightArrow,
                            height: 24.h,
                            width: 24.w,
                          ),
                        ],
                      ),
                      onTap:() {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: AppColor.cf7f7f7,
                          builder: (context) => const FaqDetailSheetScreen(),
                        );

                      },
                    ),
                    UIHelper.verticalSpace(16.h),
                    Container(
                      height: 2,
                      width: double.infinity,
                      color: Color(0xffE0E0E0),
                    ),
                  ],
                ),
              );
              }
          )
        ],
      ),)),
    );
  }
}
