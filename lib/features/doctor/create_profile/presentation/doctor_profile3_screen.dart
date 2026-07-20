import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/networks/api_acess.dart';
import '../../../../assets_helper/app_colors.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_image.dart';
import '../../../../common_widgets/auth_button.dart';
import '../../../../constants/app_constants.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';

class DoctorCreateProfile3Screen extends StatefulWidget {
  final String dateOfBirth,cpf,gender,accountType,monthly_income,annual_income_for_company,company_telephone_number,business_name;
  const DoctorCreateProfile3Screen({super.key, required this.monthly_income, required this.annual_income_for_company, required this.company_telephone_number, required this.business_name, required this.dateOfBirth, required this.cpf, required this.gender, required this.accountType});

  @override
  State<DoctorCreateProfile3Screen> createState() => _DoctorCreateProfile3ScreenState();
}

class _DoctorCreateProfile3ScreenState extends State<DoctorCreateProfile3Screen> {
  final ImagePicker _picker = ImagePicker();
  XFile? _selectedImage;

  Future<void> _pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() {
        _selectedImage = pickedFile;
        print('New Image path: ${pickedFile.path}');

      });
    }
  }

  void initState() {
    super.initState();


    print('=== Doctor Profile3 Screen Data ===');
    print('Date of Birth: ${widget.dateOfBirth}');
    print('CPF: ${widget.cpf}');
    print('Gender: ${widget.gender}');
    print('AccountType: ${widget.accountType}');
    print('Monthly_income: ${widget.monthly_income}');
    print('Annual_income_for_company: ${widget.annual_income_for_company}');
    print('Company_telephone_number: ${widget.company_telephone_number}');
    print('Business_name: ${widget.business_name}');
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
                    AppImages.indicator3,
                    height: 10.h,
                    width: double.infinity,
                  ),
                  UIHelper.verticalSpace(24.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Upload Profile Photo",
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

                  _selectedImage == null ? Image.asset(
                    AppImages.imgPlaceholder,
                    height: 205.h,
                    width: double.infinity,
                  ) : ClipRRect(
                    child: Image.file(
                      File(_selectedImage!.path),
                      width: double.infinity,
                      height: 205.h,
                      fit: BoxFit.cover,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),

                  UIHelper.verticalSpace(24.h),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            _pickImage(ImageSource.camera);
                          },
                          child: Image.asset(
                            AppImages.takePhoto,
                            height: 45.h,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      UIHelper.horizontalSpace(20.w),
                      Expanded(
                          child: GestureDetector(
                            onTap: () {
                              _pickImage(ImageSource.gallery);
                            },
                            child: Image.asset(
                              AppImages.uploadPhoto,
                              height: 45.h,
                              fit: BoxFit.contain,
                            ),
                          )),
                    ],
                  ),
                  UIHelper.verticalSpace(80.h),
                  AuthButton(
                    text: "Continue",
                    onTap: () async {
                      try {

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Profile Create...')),
                        );



                        File? profilePhotoFile = _selectedImage != null ? File(_selectedImage!.path) : null;


                        bool success = await postDoctorCreateProfileRxObj.doctorCreateProfileApi(
                          date_of_birth: widget.dateOfBirth,
                          cpf_personal: widget.cpf,
                          gender: widget.gender,
                          account_type: widget.accountType,
                          monthly_income: widget.monthly_income,
                          company_telephone_number: widget.company_telephone_number,
                          business_name: widget.business_name,
                          annual_income_for_company: widget.annual_income_for_company,
                          profile_picture: profilePhotoFile,

                        );

                        if (success) {
                          appData.write(kKeyProfileCreate, true);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Profile Update successfully')),
                          );

                          NavigationService.navigateTo(Routes.doctorBottomNav);
                        } else {

                        }
                      } catch (e) {

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Profile Update Problem $e')),
                        );
                        print('Update Problem: $e');
                      }


                    },
                    isButton: true,
                  ),
                  UIHelper.verticalSpace(17.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          NavigationService.navigateTo(Routes.doctorBottomNav);
                        },
                        child: Row(
                          children: [
                            Text(
                              'Complete this later, You can ',
                              style: TextFontStyle.urbanist10W400
                                  .copyWith(color: AppColor.c000000, fontSize: 12),
                            ),
                            Text(
                              'SKIP',
                              style: TextFontStyle.urbanist10W500
                                  .copyWith(color: AppColor.c9735FE, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          )),
    );
  }
}
