// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:weslley_brito/helpers/all_routes.dart';
// import '../../../../assets_helper/app_colors.dart';
// import '../../../../assets_helper/app_fonts.dart';
// import '../../../../assets_helper/app_image.dart';
// import '../../../../common_widgets/auth_button.dart';
// import '../../../../helpers/navigation_service.dart';
// import '../../../../helpers/ui_helpers.dart';
//
// class CreateProfile3Screen extends StatefulWidget {
//   final String dateOfBirth,cpf,gender,motherName,zipcode,houseNumber,road,neighborhood,complement,city,state;
//   const CreateProfile3Screen({super.key, required this.dateOfBirth, required this.cpf, required this.gender, required this.motherName, required this.zipcode, required this.houseNumber, required this.road, required this.neighborhood, required this.complement, required this.city, required this.state,});
//
//   @override
//   State<CreateProfile3Screen> createState() => _CreateProfile3ScreenState();
// }
//
// class _CreateProfile3ScreenState extends State<CreateProfile3Screen> {
//
//
//
//   final ImagePicker _picker = ImagePicker();
//   XFile? _selectedImage;
//
//   Future<void> _pickImage(ImageSource source) async {
//     final XFile? pickedFile = await _picker.pickImage(source: source);
//
//     if (pickedFile != null) {
//       setState(() {
//         _selectedImage = pickedFile;
//         print('New Image path: ${pickedFile.path}');
//       });
//     }
//   }
//
//   @override
//   void initState() {
//     super.initState();
//
//
//
//
//
//     print('=== CreateProfile2Screen Data ===');
//     print('Date of Birth: ${widget.dateOfBirth}');
//     print('CPF: ${widget.cpf}');
//     print('Gender: ${widget.gender}');
//     print('Mother\'s Name: ${widget.motherName}');
//
//     print('zipcode: ${widget.zipcode}');
//     print('houseNumber: ${widget.houseNumber}');
//     print('road: ${widget.road}');
//     print('neighborhood: ${widget.neighborhood}');
//     print('complement: ${widget.complement}');
//     print('city: ${widget.city}');
//     print('state: ${widget.state}');
//     print('============================');
//   }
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
//               UIHelper.verticalSpace(16.h),
//               Image.asset(
//                 AppImages.indicator3,
//                 height: 10.h,
//                 width: double.infinity,
//               ),
//               UIHelper.verticalSpace(24.h),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     "Upload Profile Photo",
//                     textAlign: TextAlign.center,
//                     style: TextFontStyle.urbanist10W500
//                         .copyWith(fontSize: 18, color: AppColor.c071431),
//                   ),
//                   GestureDetector(
//                     onTap: () {
//                       NavigationService.goBack;
//                     },
//                     child: Text(
//                       "Back",
//                       textAlign: TextAlign.center,
//                       style: TextFontStyle.urbanist10W400
//                           .copyWith(fontSize: 14, color: AppColor.c071431),
//                     ),
//                   ),
//                 ],
//               ),
//               UIHelper.verticalSpace(24.h),
//
//               _selectedImage == null ? Image.asset(
//                 AppImages.imgPlaceholder,
//                 height: 205.h,
//                 width: double.infinity,
//               ) : ClipRRect(
//                 child: Image.file(
//                   File(_selectedImage!.path),
//                   width: double.infinity,
//                   height: 205.h,
//                   fit: BoxFit.cover,
//                 ),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//
//               UIHelper.verticalSpace(24.h),
//               Row(
//                 children: [
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: () {
//                         _pickImage(ImageSource.camera);
//                       },
//                       child: Image.asset(
//                         AppImages.takePhoto,
//                         height: 45.h,
//                         fit: BoxFit.contain,
//                       ),
//                     ),
//                   ),
//                   UIHelper.horizontalSpace(20.w),
//                   Expanded(
//                       child: GestureDetector(
//                     onTap: () {
//                       _pickImage(ImageSource.gallery);
//                     },
//                     child: Image.asset(
//                       AppImages.uploadPhoto,
//                       height: 45.h,
//                       fit: BoxFit.contain,
//                     ),
//                   )),
//                 ],
//               ),
//               UIHelper.verticalSpace(80.h),
//               AuthButton(
//                 text: "Continue",
//                 onTap: () {
//                   NavigationService.navigateTo(Routes.clientBottomNav);
//                 },
//                 isButton: true,
//               ),
//               UIHelper.verticalSpace(17.h),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   GestureDetector(
//                     onTap: () {
//                       NavigationService.navigateTo(Routes.clientBottomNav);
//                     },
//                     child: Row(
//                       children: [
//                         Text(
//                           'Complete this later, You can ',
//                           style: TextFontStyle.urbanist10W400
//                               .copyWith(color: AppColor.c000000, fontSize: 12),
//                         ),
//                         Text(
//                           'SKIP',
//                           style: TextFontStyle.urbanist10W500
//                               .copyWith(color: AppColor.c9735FE, fontSize: 12),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       )),
//     );
//   }
// }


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

class CreateProfile3Screen extends StatefulWidget {
  final String dateOfBirth,cpf,gender,motherName,zipcode,houseNumber,road,neighborhood,complement,city,state;
  const CreateProfile3Screen({super.key, required this.dateOfBirth, required this.cpf, required this.gender, required this.motherName, required this.zipcode, required this.houseNumber, required this.road, required this.neighborhood, required this.complement, required this.city, required this.state,});

  @override
  State<CreateProfile3Screen> createState() => _CreateProfile3ScreenState();
}

class _CreateProfile3ScreenState extends State<CreateProfile3Screen> {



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

  @override
  void initState() {
    super.initState();


    print('=== CreateProfile2Screen Data ===');
    print('Date of Birth: ${widget.dateOfBirth}');
    print('CPF: ${widget.cpf}');
    print('Gender: ${widget.gender}');
    print('Mother\'s Name: ${widget.motherName}');
    print('zipcode: ${widget.zipcode}');
    print('houseNumber: ${widget.houseNumber}');
    print('road: ${widget.road}');
    print('neighborhood: ${widget.neighborhood}');
    print('complement: ${widget.complement}');
    print('city: ${widget.city}');
    print('state: ${widget.state}');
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
                    text: "Finish",
                    onTap: () async {
                      try {

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Profile Create...')),
                        );


                        if (_selectedImage == null) {
                          throw Exception("Profile photo is required");
                        }

                        File profilePhotoFile = File(_selectedImage!.path);


                        bool success = await postPatientCreateProfileRxObj.patientCreateProfileApi(
                          date_of_birth: widget.dateOfBirth,
                          cpf: widget.cpf,
                          gender: widget.gender,
                          mother_name: widget.motherName,
                          zipcode: widget.zipcode,
                          house_number: widget.houseNumber,
                          road: widget.road,
                          neighborhood: widget.neighborhood,
                          complement: widget.complement,
                          city: widget.city,
                          state: widget.state,
                          profile_photo: profilePhotoFile,
                        );

                        if (success) {
                          appData.write(kKeyProfileCreate, true);

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Profile Update successfully')),
                          );

                          NavigationService.navigateTo(Routes.clientBottomNav);
                        } else {

                        }
                      } catch (e) {

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Profile Update Problem $e')),
                        );
                        print('Update Problem: $e');
                      }



                      print('MotherName: ${widget.motherName}');
                      print('Date of Birth: ${widget.dateOfBirth}');
                      print('CPF: ${widget.cpf}');
                      print('Gender: ${widget.gender}');
                      print('Zipcode: ${widget.zipcode}');
                      print('House Number: ${widget.houseNumber}');
                      print('Road: ${widget.road}');
                      print('Neighborhood: ${widget.neighborhood}');
                      print('Complement: ${widget.complement}');
                      print('City: ${widget.city}');
                      print('State: ${widget.state}');

                    },
                    isButton: true,
                  ),
                  UIHelper.verticalSpace(17.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () {
                          NavigationService.navigateTo(Routes.clientBottomNav);
                        },
                        child: Row(
                          children: [
                            Text(
                              'Complete this later, You can ',
                              style: TextFontStyle.urbanist10W400
                                  .copyWith(color: AppColor.c000000, fontSize: 12.sp),
                            ),
                            Text(
                              'SKIP',
                              style: TextFontStyle.urbanist10W500
                                  .copyWith(color: AppColor.c9735FE, fontSize: 12.sp),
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

