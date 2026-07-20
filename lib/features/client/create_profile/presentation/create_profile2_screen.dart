import 'package:flutter/material.dart';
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

class CreateProfile2Screen extends StatefulWidget {
  final String dateOfBirth,cpf,gender,motherName;
  const CreateProfile2Screen({super.key, required this.dateOfBirth, required this.cpf, required this.gender, required this.motherName});

  @override
  State<CreateProfile2Screen> createState() => _CreateProfile2ScreenState();
}

class _CreateProfile2ScreenState extends State<CreateProfile2Screen> {
  TextEditingController zipController = TextEditingController();
  TextEditingController houseController = TextEditingController();
  TextEditingController roadController = TextEditingController();
  TextEditingController neighborhoodController = TextEditingController();
  TextEditingController complimentController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();

  @override
  void initState() {
    super.initState();

    print('=== CreateProfile2Screen Data ===');
    print('Date of Birth: ${widget.dateOfBirth}');
    print('CPF: ${widget.cpf}');
    print('Gender: ${widget.gender}');
    print('Mother\'s Name: ${widget.motherName}');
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
                AppImages.indicator2,
                height: 10.h,
                width: double.infinity,
              ),
              UIHelper.verticalSpace(24.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Personal Information",
                    textAlign: TextAlign.center,
                    style: TextFontStyle.urbanist10W500
                        .copyWith(fontSize: 18.sp, color: AppColor.c071431),
                  ),
                  GestureDetector(
                    onTap: () {
                      NavigationService.goBack;
                    },
                    child: Text(
                      "Back",
                      textAlign: TextAlign.center,
                      style: TextFontStyle.urbanist10W400
                          .copyWith(fontSize: 14.sp, color: AppColor.c071431),
                    ),
                  ),
                ],
              ),
              UIHelper.verticalSpace(24.h),

              /// ======================= Zip Code ====================== ///
              Text(
                "Zip Code",
                style: TextFontStyle.urbanist10W500
                    .copyWith(fontSize: 16.sp, color: AppColor.c071431),
              ),
              UIHelper.verticalSpace(8.h),
              CustomTextField(
                controller: zipController,
                hintText: "Enter your zip code",
                fieldColor: Colors.transparent,
                borderColor: Color(0xffebebeb),
                height: 45.h,
              ),
              UIHelper.verticalSpace(16.h),

              /// ======================= House Road ====================== ///
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "House Number",
                          style: TextFontStyle.urbanist10W500
                              .copyWith(fontSize: 16.sp, color: AppColor.c071431),
                        ),
                        UIHelper.verticalSpace(8.h),
                        CustomTextField(
                          controller: houseController,
                          hintText: "Your House Number",
                          fieldColor: Colors.transparent,
                          borderColor: Color(0xffebebeb),
                          height: 45.h,
                        ),
                      ],
                    ),
                  ),
                  UIHelper.horizontalSpace(20.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Road",
                          style: TextFontStyle.urbanist10W500
                              .copyWith(fontSize: 16.sp, color: AppColor.c071431),
                        ),
                        UIHelper.verticalSpace(8.h),
                        CustomTextField(
                          controller: roadController,
                          hintText: "The Road",
                          fieldColor: Colors.transparent,
                          borderColor: Color(0xffebebeb),
                          height: 45.h,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              UIHelper.verticalSpace(16.h),

              /// ======================= Neighborhood Complement ====================== ///
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Neighborhood",
                          style: TextFontStyle.urbanist10W500
                              .copyWith(fontSize: 16.sp, color: AppColor.c071431),
                        ),
                        UIHelper.verticalSpace(8.h),
                        CustomTextField(
                          controller: neighborhoodController,
                          hintText: "Neighborhood",
                          fieldColor: Colors.transparent,
                          borderColor: Color(0xffebebeb),
                          height: 45.h,
                        ),
                      ],
                    ),
                  ),
                  UIHelper.horizontalSpace(20.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Compliment",
                          style: TextFontStyle.urbanist10W500
                              .copyWith(fontSize: 16.sp, color: AppColor.c071431),
                        ),
                        UIHelper.verticalSpace(8.h),
                        CustomTextField(
                          controller: complimentController,
                          hintText: "Enter Compliment",
                          fieldColor: Colors.transparent,
                          borderColor: Color(0xffebebeb),
                          height: 45.h,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              UIHelper.verticalSpace(16.h),

              /// ======================= City State ====================== ///
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "City",
                          style: TextFontStyle.urbanist10W500
                              .copyWith(fontSize: 16.sp, color: AppColor.c071431),
                        ),
                        UIHelper.verticalSpace(8.h),
                        CustomTextField(
                          controller: cityController,
                          hintText: "Select City",
                          fieldColor: Colors.transparent,
                          borderColor: Color(0xffebebeb),
                          height: 45.h,
                        ),
                      ],
                    ),
                  ),
                  UIHelper.horizontalSpace(20.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "State",
                          style: TextFontStyle.urbanist10W500
                              .copyWith(fontSize: 16.sp, color: AppColor.c071431),
                        ),
                        UIHelper.verticalSpace(8.h),
                        CustomTextField(
                          controller: stateController,
                          hintText: "The State",
                          fieldColor: Colors.transparent,
                          borderColor: Color(0xffebebeb),
                          height: 45.h,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              UIHelper.verticalSpace(50.h),

              AuthButton(
                text: "Continue",
                onTap: () {

                  if(zipController.text.isEmpty || cityController.text.isEmpty || stateController.text.isEmpty) {
                    ToastUtil.showShortToast("Zip, City, State is required");
                    return;
                  }

                  NavigationService.navigateToWithArgs(Routes.createProfile3Screen,{
                    'cpf': widget.cpf,
                    'dateOfBirth': widget.dateOfBirth,
                    'gender': widget.gender,
                    'motherName': widget.motherName,

                    'zipcode':zipController.text,
                    'houseNumber':houseController.text,
                    'road':roadController.text,
                    'neighborhood':neighborhoodController.text,
                    'complement':complimentController.text,
                    'city':cityController.text,
                    'state':stateController.text,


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
