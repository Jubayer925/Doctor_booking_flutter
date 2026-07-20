import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_fonts.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import '../../../../assets_helper/app_icons.dart';
import '../../../../common_widgets/custom_textfeild.dart';

class PendingPersonalData2 extends StatefulWidget {
  const PendingPersonalData2({super.key});

  @override
  State<PendingPersonalData2> createState() => _PendingPersonalData2State();
}

class _PendingPersonalData2State extends State<PendingPersonalData2> {

  var selectedGender = 'male';
  TextEditingController dateController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalSpace(53.h),
            Text(
              "Personal Data",
              style: TextFontStyle.urbanist10W500.copyWith(
                  fontSize: 20,
                  color: Color(0xff071431)
              ),
            ),
            UIHelper.verticalSpace(8.h),
            Text(
              "Make sure that bank account CPF is the same as the CFP registered on the platform!",
              style: TextFontStyle.urbanist10W400.copyWith(
                  fontSize: 14,
                  color: Color(0xff798090)
              ),
            ),
            UIHelper.verticalSpace(12.h),
            Image.asset(AppImages.pendingIndicator2, height: 10.h, width: 181.w, fit: BoxFit.contain,),
            Container(
              color: Colors.transparent,
              width: double.infinity,
              child: Padding(padding: EdgeInsets.symmetric( vertical: 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Address Information",
                      style: TextFontStyle.urbanist10W600.copyWith(
                          fontSize: 16, color: AppColor.c000000
                      ),
                    ),
                    UIHelper.verticalSpace(18.h),
                    Text(
                      "Name",
                      style: TextFontStyle.urbanist10W500
                          .copyWith(fontSize: 16, color: AppColor.c071431),
                    ),
                    UIHelper.verticalSpace(8.h),
                    CustomTextField(
                      controller: TextEditingController(),
                      hintText: "Enter your name",
                      fieldColor: Colors.transparent,
                      borderColor: Color(0xffebebeb),
                      height: 45.h,
                    ),
                    UIHelper.verticalSpace(16.h),
                    Text(
                      "Date Of Birth",
                      style: TextFontStyle.urbanist10W500
                          .copyWith(fontSize: 16, color: AppColor.c071431),
                    ),
                    UIHelper.verticalSpace(8.h),
                    CustomTextField(
                      controller: dateController,
                      read: true,
                      rightIcon: AppIcons.calendarIcon,
                      onRightTap: () async {
                        FocusScope.of(context)
                            .requestFocus(FocusNode()); // Close keyboard if open

                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(1970),
                          lastDate: DateTime(2100),
                        );

                        if (pickedDate != null) {
                          dateController.text =
                          "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                        }
                      },
                      hintText: "DD/MM/YYY",
                      fieldColor: Colors.transparent,
                      borderColor: Color(0xffebebeb),
                      height: 45.h,
                    ),
                    UIHelper.verticalSpace(16.h),

                    /// ======================= Cadastro de Pessoas Fisicas (CPF)e ====================== ///
                    Text(
                      "Cadastro de Pessoas Fisicas (CPF)",
                      style: TextFontStyle.urbanist10W500
                          .copyWith(fontSize: 16, color: AppColor.c071431),
                    ),
                    UIHelper.verticalSpace(8.h),
                    CustomTextField(
                      controller: TextEditingController(),
                      hintText: "999.999.999.99",
                      fieldColor: Colors.transparent,
                      borderColor: Color(0xffebebeb),
                      height: 45.h,
                    ),
                    UIHelper.verticalSpace(16.h),

                    Text(
                      "Phone number",
                      style: TextFontStyle.urbanist10W500
                          .copyWith(fontSize: 16, color: AppColor.c071431),
                    ),
                    UIHelper.verticalSpace(8.h),
                    CustomTextField(
                      controller: TextEditingController(),
                      hintText: "Phone number",
                      fieldColor: Colors.transparent,
                      borderColor: Color(0xffebebeb),
                      height: 45.h,
                    ),
                    UIHelper.verticalSpace(16.h),

                    /// ======================= Gender ====================== ///
                    Text(
                      "Gender",
                      style: TextFontStyle.urbanist10W500
                          .copyWith(fontSize: 16, color: AppColor.c071431),
                    ),
                    UIHelper.verticalSpace(8.h),
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedGender = "male";
                              });
                            },
                            child: Container(
                              height: 46.h,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                  color: selectedGender == "male"
                                      ? Color(0xfff3effe)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                      width: 1,
                                      color: selectedGender == "male"
                                          ? Color(0xffa037fe)
                                          : AppColor.cE8E8E8)),
                              child: Center(
                                child: Text(
                                  "Male",
                                  style: TextFontStyle.urbanist10W400.copyWith(
                                      fontSize: 14, color: AppColor.c757575),
                                ),
                              ),
                            ),
                          ),
                        ),
                        UIHelper.horizontalSpace(8.w),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedGender = "female";
                              });
                            },
                            child: Container(
                              height: 46.h,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                  color: selectedGender == "female"
                                      ? Color(0xfff3effe)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                      width: 1,
                                      color: selectedGender == "female"
                                          ? Color(0xffa037fe)
                                          : AppColor.cE8E8E8)),
                              child: Center(
                                child: Text(
                                  "Female",
                                  style: TextFontStyle.urbanist10W400.copyWith(
                                      fontSize: 14, color: AppColor.c757575),
                                ),
                              ),
                            ),
                          ),
                        ),
                        UIHelper.horizontalSpace(8.w),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedGender = "other";
                              });
                            },
                            child: Container(
                              height: 46.h,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                  color: selectedGender == "other"
                                      ? Color(0xfff3effe)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                      width: 1,
                                      color: selectedGender == "other"
                                          ? Color(0xffa037fe)
                                          : AppColor.cE8E8E8)),
                              child: Center(
                                child: Text(
                                  "Other",
                                  style: TextFontStyle.urbanist10W400.copyWith(
                                      fontSize: 14, color: AppColor.c757575),
                                ),
                              ),
                            ),
                          ),
                        ),
                        UIHelper.horizontalSpace(8.w),
                      ],
                    ),
                  ],
                ),
              ),

            ),

            Expanded(child: SizedBox()),
            AuthButton(text: "Confirm", onTap: () {
              NavigationService.navigateTo(Routes.addVideoScreen);
            }),
            UIHelper.verticalSpace(34.h)
          ],
        ),
      ),
    );
  }
}
