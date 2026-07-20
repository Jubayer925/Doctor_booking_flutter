// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:weslley_brito/assets_helper/app_icons.dart';
// import 'package:weslley_brito/common_widgets/auth_button.dart';
// import 'package:weslley_brito/helpers/all_routes.dart';
// import 'package:weslley_brito/helpers/navigation_service.dart';
// import 'package:weslley_brito/helpers/ui_helpers.dart';
// import '../../../../assets_helper/app_colors.dart';
// import '../../../../assets_helper/app_fonts.dart';
// import '../../../../assets_helper/app_image.dart';
// import '../../../../common_widgets/custom_textfeild.dart';
//
// class CreateProfile1Screen extends StatefulWidget {
//   const CreateProfile1Screen({super.key});
//
//   @override
//   State<CreateProfile1Screen> createState() => _CreateProfile1ScreenState();
// }
//
// class _CreateProfile1ScreenState extends State<CreateProfile1Screen> {
//   var selectedGender = "";
//   TextEditingController dateController = TextEditingController();
//   TextEditingController cpfController = TextEditingController();
//   TextEditingController mothersNameController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColor.cFFFFFF,
//       body: SafeArea(
//           child: SingleChildScrollView(
//         child: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 24),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               UIHelper.verticalSpace(25.h),
//               Image.asset(
//                 AppImages.appBarImg,
//                 height: 64.h,
//                 width: 224.w,
//               ),
//               UIHelper.verticalSpace(16.h),
//               Text(
//                 "Set Up your Account",
//                 maxLines: 2,
//                 textAlign: TextAlign.center,
//                 style: TextFontStyle.urbanist10W600
//                     .copyWith(fontSize: 18, color: AppColor.c071431),
//               ),
//               UIHelper.verticalSpace(8.h),
//               Text(
//                 "Enter your information to complete your registration",
//                 maxLines: 2,
//                 style: TextFontStyle.urbanist10W400
//                     .copyWith(fontSize: 14, color: AppColor.c071431),
//               ),
//
//               UIHelper.verticalSpace(16.h),
//               Image.asset(
//                 AppImages.indicator1,
//                 height: 10.h,
//                 width: double.infinity,
//               ),
//               UIHelper.verticalSpace(24.h),
//               Text(
//                 "Personal Information",
//                 maxLines: 2,
//                 textAlign: TextAlign.center,
//                 style: TextFontStyle.urbanist10W500
//                     .copyWith(fontSize: 18, color: AppColor.c071431),
//               ),
//               UIHelper.verticalSpace(24.h),
//
//               /// ======================= Birth Date ====================== ///
//               Text(
//                 "Date Of Birth",
//                 style: TextFontStyle.urbanist10W500
//                     .copyWith(fontSize: 16, color: AppColor.c071431),
//               ),
//               UIHelper.verticalSpace(8.h),
//               CustomTextField(
//                 controller: dateController,
//                 read: true,
//                 rightIcon: AppIcons.calendarIcon,
//                 onRightTap: () async {
//                   FocusScope.of(context)
//                       .requestFocus(FocusNode()); // Close keyboard if open
//
//                   DateTime? pickedDate = await showDatePicker(
//                     context: context,
//                     initialDate: DateTime.now(),
//                     firstDate: DateTime(2000),
//                     lastDate: DateTime(2100),
//                   );
//
//                   if (pickedDate != null) {
//                     dateController.text =
//                         "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
//                   }
//                 },
//                 hintText: "DD/MM/YYY",
//                 fieldColor: Colors.transparent,
//                 borderColor: Color(0xffebebeb),
//                 height: 45.h,
//               ),
//               UIHelper.verticalSpace(16.h),
//
//               /// ======================= Cadastro de Pessoas Fisicas (CPF)e ====================== ///
//               Text(
//                 "Cadastro de Pessoas Fisicas (CPF)",
//                 style: TextFontStyle.urbanist10W500
//                     .copyWith(fontSize: 16, color: AppColor.c071431),
//               ),
//               UIHelper.verticalSpace(8.h),
//               CustomTextField(
//                 controller: cpfController,
//                 hintText: "999.999.999.99",
//                 fieldColor: Colors.transparent,
//                 borderColor: Color(0xffebebeb),
//                 height: 45.h,
//               ),
//               UIHelper.verticalSpace(16.h),
//
//               /// ======================= Gender ====================== ///
//               Text(
//                 "Gender",
//                 style: TextFontStyle.urbanist10W500
//                     .copyWith(fontSize: 16, color: AppColor.c071431),
//               ),
//               UIHelper.verticalSpace(8.h),
//               Row(
//                 children: [
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: () {
//                         setState(() {
//                           selectedGender = "male";
//                         });
//                       },
//                       child: Container(
//                         height: 46.h,
//                         width: double.infinity,
//                         decoration: BoxDecoration(
//                             color: selectedGender == "male"
//                                 ? Color(0xfff3effe)
//                                 : Colors.transparent,
//                             borderRadius: BorderRadius.circular(12),
//                             border: Border.all(
//                                 width: 1,
//                                 color: selectedGender == "male"
//                                     ? Color(0xffa037fe)
//                                     : AppColor.cE8E8E8)),
//                         child: Center(
//                           child: Text(
//                             "Male",
//                             style: TextFontStyle.urbanist10W400.copyWith(
//                                 fontSize: 14, color: AppColor.c757575),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   UIHelper.horizontalSpace(8.w),
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: () {
//                         setState(() {
//                           selectedGender = "female";
//                         });
//                       },
//                       child: Container(
//                         height: 46.h,
//                         width: double.infinity,
//                         decoration: BoxDecoration(
//                             color: selectedGender == "female"
//                                 ? Color(0xfff3effe)
//                                 : Colors.transparent,
//                             borderRadius: BorderRadius.circular(12),
//                             border: Border.all(
//                                 width: 1,
//                                 color: selectedGender == "female"
//                                     ? Color(0xffa037fe)
//                                     : AppColor.cE8E8E8)),
//                         child: Center(
//                           child: Text(
//                             "Female",
//                             style: TextFontStyle.urbanist10W400.copyWith(
//                                 fontSize: 14, color: AppColor.c757575),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   UIHelper.horizontalSpace(8.w),
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: () {
//                         setState(() {
//                           selectedGender = "other";
//                         });
//                       },
//                       child: Container(
//                         height: 46.h,
//                         width: double.infinity,
//                         decoration: BoxDecoration(
//                             color: selectedGender == "other"
//                                 ? Color(0xfff3effe)
//                                 : Colors.transparent,
//                             borderRadius: BorderRadius.circular(12),
//                             border: Border.all(
//                                 width: 1,
//                                 color: selectedGender == "other"
//                                     ? Color(0xffa037fe)
//                                     : AppColor.cE8E8E8)),
//                         child: Center(
//                           child: Text(
//                             "Other",
//                             style: TextFontStyle.urbanist10W400.copyWith(
//                                 fontSize: 14, color: AppColor.c757575),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   UIHelper.horizontalSpace(8.w),
//                 ],
//               ),
//               UIHelper.verticalSpace(16.h),
//
//               /// ======================= Mother's Name ====================== ///
//               Text(
//                 "Mother\'s Name",
//                 style: TextFontStyle.urbanist10W500
//                     .copyWith(fontSize: 16, color: AppColor.c071431),
//               ),
//               UIHelper.verticalSpace(8.h),
//               CustomTextField(
//                 controller: mothersNameController,
//                 hintText: "My Mama",
//                 fieldColor: Colors.transparent,
//                 borderColor: Color(0xffebebeb),
//                 height: 45.h,
//               ),
//               UIHelper.verticalSpace(50.h),
//
//               /// ==================  Button ============== ///
//               AuthButton(
//                 text: "Continue",
//                 onTap: () {
//                   NavigationService.navigateToWithArgs(Routes.createProfile2Screen,{
//
//                     'cpf': cpfController.text,
//                     'dateOfBirth': dateController.text,
//                     'gender': selectedGender.toString(),
//                     'motherName': mothersNameController.text,
//
//
//
//                   });
//                 },
//                 isButton: true,
//               ),
//               UIHelper.verticalSpace(20.h)
//             ],
//           ),
//         ),
//       )),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_icons.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import 'package:weslley_brito/helpers/toast.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import '../../../../assets_helper/app_colors.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_image.dart';
import '../../../../common_widgets/custom_textfeild.dart';

class CreateProfile1Screen extends StatefulWidget {
  const CreateProfile1Screen({super.key});

  @override
  State<CreateProfile1Screen> createState() => _CreateProfile1ScreenState();
}

class _CreateProfile1ScreenState extends State<CreateProfile1Screen> {
  var selectedGender = "";
  TextEditingController dateController = TextEditingController();
  TextEditingController cpfController = TextEditingController();
  TextEditingController mothersNameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cFFFFFF,
      body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIHelper.verticalSpace(25.h),
                  Image.asset(
                    AppImages.appBarImg,
                    height: 64.h,
                    width: 224.w,
                  ),
                  UIHelper.verticalSpace(16.h),
                  Text(
                    "Set Up your Account",
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    style: TextFontStyle.urbanist10W600
                        .copyWith(fontSize: 18.sp, color: AppColor.c071431),
                  ),
                  UIHelper.verticalSpace(8.h),
                  Text(
                    "Enter your information to complete your registration",
                    maxLines: 2,
                    style: TextFontStyle.urbanist10W400
                        .copyWith(fontSize: 14.sp, color: AppColor.c071431),
                  ),

                  UIHelper.verticalSpace(16.h),
                  Image.asset(
                    AppImages.indicator1,
                    height: 10.h,
                    width: double.infinity,
                  ),
                  UIHelper.verticalSpace(24.h),
                  Text(
                    "Personal Information",
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    style: TextFontStyle.urbanist10W500
                        .copyWith(fontSize: 18.sp, color: AppColor.c071431),
                  ),
                  UIHelper.verticalSpace(24.h),

                  /// ======================= Birth Date ====================== ///
                  Text(
                    "Date Of Birth",
                    style: TextFontStyle.urbanist10W500
                        .copyWith(fontSize: 16.sp, color: AppColor.c071431),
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
                        .copyWith(fontSize: 16.sp, color: AppColor.c071431),
                  ),
                  UIHelper.verticalSpace(8.h),
                  CustomTextField(
                    controller: cpfController,
                    hintText: "999.999.999.99",
                    fieldColor: Colors.transparent,
                    borderColor: Color(0xffebebeb),
                    height: 45.h,
                  ),
                  UIHelper.verticalSpace(16.h),

                  /// ======================= Gender ====================== ///
                  Text(
                    "Gender",
                    style: TextFontStyle.urbanist10W500
                        .copyWith(fontSize: 16.sp, color: AppColor.c071431),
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
                                    fontSize: 14.sp, color: AppColor.c757575),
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
                                    fontSize: 14.sp, color: AppColor.c757575),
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
                                    fontSize: 14.sp, color: AppColor.c757575),
                              ),
                            ),
                          ),
                        ),
                      ),
                      UIHelper.horizontalSpace(8.w),
                    ],
                  ),
                  UIHelper.verticalSpace(16.h),

                  /// ======================= Mother's Name ====================== ///
                  Text(
                    "Mother\'s Name",
                    style: TextFontStyle.urbanist10W500
                        .copyWith(fontSize: 16.sp, color: AppColor.c071431),
                  ),
                  UIHelper.verticalSpace(8.h),
                  CustomTextField(
                    controller: mothersNameController,
                    hintText: "My Mama",
                    fieldColor: Colors.transparent,
                    borderColor: Color(0xffebebeb),
                    height: 45.h,
                  ),
                  UIHelper.verticalSpace(50.h),

                  /// ==================  Button ============== ///
                  AuthButton(
                    text: "Continue",
                    onTap: () {

                      if(dateController.text.isEmpty || cpfController.text.isEmpty || selectedGender.isEmpty) {
                        ToastUtil.showShortToast("Date, Gender, CPF is required");
                        return;
                      }

                      NavigationService.navigateToWithArgs(Routes.createProfile2Screen,{

                        'cpf': cpfController.text,
                        'dateOfBirth': dateController.text,
                        'gender': selectedGender,
                        'motherName': mothersNameController.text,
                      });
                    },
                    isButton: true,
                  ),
                  UIHelper.verticalSpace(20.h)
                ],
              ),
            ),
          )),
    );
  }
}

