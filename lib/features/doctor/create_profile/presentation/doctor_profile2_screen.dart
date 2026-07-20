import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_image.dart';
import '../../../../common_widgets/auth_button.dart';
import '../../../../common_widgets/custom_textfeild.dart';
import '../../../../helpers/toast.dart';
import '../../../../helpers/ui_helpers.dart';

class DoctorCreateProfile2Screen extends StatefulWidget {
  final String dateOfBirth,cpf,gender,accountType;
  const DoctorCreateProfile2Screen({super.key, required this.dateOfBirth, required this.cpf, required this.gender, required this.accountType});

  @override
  State<DoctorCreateProfile2Screen> createState() => _DoctorCreateProfile2ScreenState();
}

class _DoctorCreateProfile2ScreenState extends State<DoctorCreateProfile2Screen> {

  TextEditingController monthly_income = TextEditingController();
  TextEditingController annual_income_for_company = TextEditingController();
  TextEditingController company_telephone_number = TextEditingController();
  TextEditingController business_name = TextEditingController();



  @override
  void initState() {
    super.initState();

    print('=== Doctor Profile2 Screen Data ===');
    print('Date of Birth: ${widget.dateOfBirth}');
    print('CPF: ${widget.cpf}');
    print('Gender: ${widget.gender}');
    print('accountType: ${widget.accountType}');
    print('============================');
  }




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
                    "Legal Information about the\nDoctor’s Company",
                    maxLines: 2,
                    style: TextFontStyle.urbanist10W600
                        .copyWith(fontSize: 18, color: AppColor.c071431),
                  ),
                  UIHelper.verticalSpace(8.h),
                  Text(
                    "Enter your information to complete your registration",
                    maxLines: 2,
                    style: TextFontStyle.urbanist10W400
                        .copyWith(fontSize: 14, color: AppColor.c071431),
                  ),

                  UIHelper.verticalSpace(16.h),
                  Image.asset(
                    AppImages.indicator2,
                    height: 10.h,
                    width: double.infinity,
                  ),
                  UIHelper.verticalSpace(24.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Legal Information",
                        textAlign: TextAlign.center,
                        style: TextFontStyle.urbanist10W500
                            .copyWith(fontSize: 18, color: AppColor.c071431),
                      ),
                      GestureDetector(
                        onTap: () {
                          NavigationService.goBack;
                        },
                        child: Text(
                          "Back",
                          textAlign: TextAlign.center,
                          style: TextFontStyle.urbanist10W400
                              .copyWith(fontSize: 14, color: AppColor.c071431),
                        ),
                      ),
                    ],
                  ),
                  UIHelper.verticalSpace(24.h),

                  /// ======================= Monthly income ====================== ///
                  Text(
                    "Monthly Income",
                    style: TextFontStyle.urbanist10W500
                        .copyWith(fontSize: 16, color: AppColor.c071431),
                  ),
                  UIHelper.verticalSpace(8.h),
                  CustomTextField(
                    controller: monthly_income,
                    hintText: "Enter your monthly income",
                    fieldColor: Colors.transparent,
                    borderColor: Color(0xffebebeb),
                    height: 45.h,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9+\-*/]'))
                    ],
                  ),
                  UIHelper.verticalSpace(16.h),

                  /// ======================= Annual income ====================== ///
                  Text(
                    "Annual Income of the Company",
                    style: TextFontStyle.urbanist10W500
                        .copyWith(fontSize: 16, color: AppColor.c071431),
                  ),
                  UIHelper.verticalSpace(8.h),
                  CustomTextField(
                    controller: annual_income_for_company,
                    hintText: "Annual income",
                    fieldColor: Colors.transparent,
                    borderColor: Color(0xffebebeb),
                    height: 45.h,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9+\-*/]'))
                    ],
                  ),
                  UIHelper.verticalSpace(16.h),

                  /// ======================= Company Telephone number ====================== ///
                  Text(
                    "Company Telephone Number",
                    style: TextFontStyle.urbanist10W500
                        .copyWith(fontSize: 16, color: AppColor.c071431),
                  ),
                  UIHelper.verticalSpace(8.h),
                  CustomTextField(
                    controller: company_telephone_number,
                    hintText: "+8801XXXXXXXXX",
                    fieldColor: Colors.transparent,
                    borderColor: Color(0xffebebeb),
                    height: 45.h,
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9+\-*/]'))
                    ],
                  ),
                  UIHelper.verticalSpace(16.h),

                  /// ======================= Company Name ====================== ///
                  Text(
                    "Business Name of the Company",
                    style: TextFontStyle.urbanist10W500
                        .copyWith(fontSize: 16, color: AppColor.c071431),
                  ),
                  UIHelper.verticalSpace(8.h),
                  CustomTextField(
                    controller: business_name,
                    hintText: "Enter Business Name",
                    fieldColor: Colors.transparent,
                    borderColor: Color(0xffebebeb),
                    height: 45.h,
                  ),
                  UIHelper.verticalSpace(50.h),

                  AuthButton(
                    text: "Continue",
                    onTap: () {

                      if(
                      monthly_income.text.isEmpty || annual_income_for_company.text.isEmpty
                      ) {
                        ToastUtil.showShortToast("Incomes are Required");
                      } else {
                        NavigationService.navigateToWithArgs(Routes.doctorCreateProfile3Screen,{
                          'business_name':business_name.text,
                          'company_telephone_number':company_telephone_number.text,
                          'annual_income_for_company':annual_income_for_company.text,
                          'monthly_income':monthly_income.text,
                          'dateOfBirth':widget.dateOfBirth,
                          'cpf':widget.cpf,
                          'gender':widget.gender,
                          'accountType':widget.accountType,
                        });
                      }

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
