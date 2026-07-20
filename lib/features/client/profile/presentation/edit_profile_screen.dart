// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:weslley_brito/assets_helper/app_colors.dart';
// import 'package:weslley_brito/assets_helper/app_image.dart';
// import 'package:weslley_brito/common_widgets/auth_button.dart';
// import 'package:weslley_brito/common_widgets/custom_textfeild.dart';
// import 'package:weslley_brito/helpers/ui_helpers.dart';
// import '../../../../assets_helper/app_fonts.dart';
// import '../../../../assets_helper/app_icons.dart';
// import '../../../../helpers/navigation_service.dart';
// import 'package:image_picker/image_picker.dart' as img_picker;
//
//
// class EditProfileScreen extends StatefulWidget {
//   final String motherName,email,phoneNumber,dateOfBirth,cpf,gender,zipcode,houseNumber,road,neighborhood,complement,city,state,profilePhoto;
//
//   const EditProfileScreen({super.key, required this.motherName, required this.email, required this.phoneNumber, required this.dateOfBirth, required this.cpf, required this.gender, required this.zipcode, required this.houseNumber, required this.road, required this.neighborhood, required this.complement, required this.city, required this.state, required this.profilePhoto});
//
//   @override
//   State<EditProfileScreen> createState() => _EditProfileScreenState();
// }
//
// class _EditProfileScreenState extends State<EditProfileScreen> {
//   TextEditingController dateController = TextEditingController();
//
//   var selectedGender = "male";
//
//   final ImagePicker _picker = ImagePicker();
//   XFile? _selectedImage;
//
//   Future<void> _pickImage(img_picker.ImageSource source) async {
//     final img_picker.XFile? pickedFile = await _picker.pickImage(source: source);
//
//     if (pickedFile != null) {
//       setState(() {
//         _selectedImage = pickedFile;
//       });
//     }
//   }
//
//   @override
//   void initState() {
//     super.initState();
//
//     print('Email: ${widget.email ?? "N/A"}');
//     print('Phone Number: ${widget.phoneNumber ?? "N/A"}');
//     print('Date of Birth: ${widget.dateOfBirth ?? "N/A"}');
//     print('CPF: ${widget.cpf ?? "N/A"}');
//     print('Gender: ${widget.gender ?? "N/A"}');
//     print('Mother Name: ${widget.motherName ?? "N/A"}');
//     print('Zipcode: ${widget.zipcode ?? "N/A"}');
//     print('House Number: ${widget.houseNumber ?? "N/A"}');
//     print('Road: ${widget.road ?? "N/A"}');
//     print('Neighborhood: ${widget.neighborhood ?? "N/A"}');
//     print('Complement: ${widget.complement ?? "N/A"}');
//     print('City: ${widget.city ?? "N/A"}');
//     print('State: ${widget.state ?? "N/A"}');
//     print('Profile Photo: ${widget.profilePhoto ?? "N/A"}');
//   }
//
//   void _showPicker(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       builder: (BuildContext bc) {
//         return SafeArea(
//           child: Wrap(
//             children: <Widget>[
//               ListTile(
//                 leading: const Icon(Icons.photo_library),
//                 title: const Text('Gallery'),
//                 onTap: () {
//                   _pickImage(img_picker.ImageSource.gallery);
//                   Navigator.of(context).pop();
//                 },
//               ),
//               ListTile(
//                 leading: const Icon(Icons.camera),
//                 title: const Text('Camera'),
//                 onTap: () {
//                   _pickImage(img_picker.ImageSource.camera);
//                   Navigator.of(context).pop();
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColor.cf7f7f7,
//       body: SafeArea(child: SingleChildScrollView(
//         child: Column(
//           children: [
//             UIHelper.verticalSpace(17.h),
//
//             /// ================ App bar ================== ///
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 24),
//               child: Row(
//                 children: [
//                   GestureDetector(
//                       onTap: () {
//                         NavigationService.goBack;
//                       },
//                       child: SvgPicture.asset(AppIcons.appBarArrow, height: 24.h, width: 24.w,)),
//                   UIHelper.horizontalSpace(12.w),
//                   Text(
//                     "Edit Profile",
//                     style: TextFontStyle.urbanist10W600.copyWith(
//                       fontSize: 16,
//                       color: AppColor.c000000,
//                     ),
//                   )
//                 ],
//               ),
//             ),
//             UIHelper.verticalSpace(50.h),
//
//             /// ================== profile photo =================== ///
//             GestureDetector(
//               onTap: () {
//                 _showPicker(context);
//               },
//               child: Stack(
//                 children: [
//                   ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.asset(AppImages.avatar2, height: 100.h, width: 100.w,),),
//                   Positioned(child: Center(child: Image.asset(AppImages.blurCamera, height: 24.h, width: 24.w,fit: BoxFit.cover,)), left: 0, right: 0, top: 0, bottom: 0,)
//                 ],
//               ),
//             ),
//             UIHelper.verticalSpace(16.h),
//             Text(
//               "Change Profile Photo",
//               style: TextFontStyle.urbanist10W400.copyWith(
//                 fontSize: 14,
//                 color: AppColor.c000000,
//               ),
//             ),
//             UIHelper.verticalSpace(32.h),
//
//             /// ===================== Account Information ====================== ///
//             Container(
//               color: AppColor.cFFFFFF,
//               width: double.infinity,
//               child: Padding(padding: EdgeInsets.symmetric(horizontal: 24, vertical: 18),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Account Information",
//                       style: TextFontStyle.urbanist10W600.copyWith(
//                           fontSize: 16, color: AppColor.c000000
//                       ),
//                     ),
//                     UIHelper.verticalSpace(18.h),
//                     SameText(
//                       txt: "Full Name",
//                     ),
//                     UIHelper.verticalSpace(10.h),
//                     SameField(
//                       hintText: "Elizabeth Olsen",
//                       controller: TextEditingController(),
//                     ),
//                     UIHelper.verticalSpace(16.h),
//                   ],
//                 ),
//               ),
//
//             ),
//             UIHelper.verticalSpace(24.h),
//             /// ===================== Account Information ====================== ///
//
//             Container(
//               color: AppColor.cFFFFFF,
//               width: double.infinity,
//               child: Padding(padding: EdgeInsets.symmetric(horizontal: 24, vertical: 18),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Personal Information",
//                       style: TextFontStyle.urbanist10W600.copyWith(
//                           fontSize: 16, color: AppColor.c000000
//                       ),
//                     ),
//                     UIHelper.verticalSpace(18.h),
//                     SameText(
//                       txt: "Date of Birth",
//                     ),
//                     UIHelper.verticalSpace(10.h),
//                     CustomTextField(
//                       controller: dateController,
//                       read: true,
//                       rightIcon: AppIcons.calendarIcon,
//                       onRightTap: () async {
//                         FocusScope.of(context)
//                             .requestFocus(FocusNode()); // Close keyboard if open
//
//                         DateTime? pickedDate = await showDatePicker(
//                           context: context,
//                           initialDate: DateTime.now(),
//                           firstDate: DateTime(2000),
//                           lastDate: DateTime(2100),
//                         );
//
//                         if (pickedDate != null) {
//                           dateController.text =
//                           "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
//                         }
//                       },
//                       hintText: "DD/MM/YYY",
//                       fieldColor: Colors.transparent,
//                       borderColor: Color(0xffebebeb),
//                       height: 45.h,
//                     ),
//                     UIHelper.verticalSpace(16.h),
//                     Text(
//                       "Gender",
//                       style: TextFontStyle.urbanist10W500
//                           .copyWith(fontSize: 16, color: AppColor.c071431),
//                     ),
//                     UIHelper.verticalSpace(8.h),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: GestureDetector(
//                             onTap: () {
//                               setState(() {
//                                 selectedGender = "male";
//                               });
//                             },
//                             child: Container(
//                               height: 46.h,
//                               width: double.infinity,
//                               decoration: BoxDecoration(
//                                   color: selectedGender == "male"
//                                       ? Color(0xfff3effe)
//                                       : Colors.white,
//                                   borderRadius: BorderRadius.circular(12),
//                                   border: Border.all(
//                                       width: 1,
//                                       color: selectedGender == "male"
//                                           ? Color(0xffa037fe)
//                                           : AppColor.cE8E8E8)),
//                               child: Center(
//                                 child: Text(
//                                   "Male",
//                                   style: TextFontStyle.urbanist10W400.copyWith(
//                                       fontSize: 14, color: AppColor.c757575),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                         UIHelper.horizontalSpace(8.w),
//                         Expanded(
//                           child: GestureDetector(
//                             onTap: () {
//                               setState(() {
//                                 selectedGender = "female";
//                               });
//                             },
//                             child: Container(
//                               height: 46.h,
//                               width: double.infinity,
//                               decoration: BoxDecoration(
//                                   color: selectedGender == "female"
//                                       ? Color(0xfff3effe)
//                                       : Colors.white,
//                                   borderRadius: BorderRadius.circular(12),
//                                   border: Border.all(
//                                       width: 1,
//                                       color: selectedGender == "female"
//                                           ? Color(0xffa037fe)
//                                           : AppColor.cE8E8E8)),
//                               child: Center(
//                                 child: Text(
//                                   "Female",
//                                   style: TextFontStyle.urbanist10W400.copyWith(
//                                       fontSize: 14, color: AppColor.c757575),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                         UIHelper.horizontalSpace(8.w),
//                         Expanded(
//                           child: GestureDetector(
//                             onTap: () {
//                               setState(() {
//                                 selectedGender = "other";
//                               });
//                             },
//                             child: Container(
//                               height: 46.h,
//                               width: double.infinity,
//                               decoration: BoxDecoration(
//                                   color: selectedGender == "other"
//                                       ? Color(0xfff3effe)
//                                       : Colors.white,
//                                   borderRadius: BorderRadius.circular(12),
//                                   border: Border.all(
//                                       width: 1,
//                                       color: selectedGender == "other"
//                                           ? Color(0xffa037fe)
//                                           : AppColor.cE8E8E8)),
//                               child: Center(
//                                 child: Text(
//                                   "Other",
//                                   style: TextFontStyle.urbanist10W400.copyWith(
//                                       fontSize: 14, color: AppColor.c757575),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                         UIHelper.horizontalSpace(8.w),
//                       ],
//                     ),
//                     UIHelper.verticalSpace(16.h),
//                     SameText(
//                       txt: "Mother\s Name",
//                     ),
//                     UIHelper.verticalSpace(10.h),
//                     SameField(
//                       hintText: "Ma Armelia",
//                       controller: TextEditingController(),
//                     ),
//                     UIHelper.verticalSpace(16.h),
//                   ],
//                 ),
//               ),
//
//             ),
//             UIHelper.verticalSpace(24.h),
//             /// =============== Address Information ================== ///
//             Container(
//               color: AppColor.cFFFFFF,
//               width: double.infinity,
//               child: Padding(padding: EdgeInsets.symmetric(horizontal: 24, vertical: 18),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Address Information",
//                       style: TextFontStyle.urbanist10W600.copyWith(
//                           fontSize: 16, color: AppColor.c000000
//                       ),
//                     ),
//                     UIHelper.verticalSpace(18.h),
//                     SameText(
//                       txt: "Zipcode",
//                     ),
//                     UIHelper.verticalSpace(10.h),
//                     SameField(
//                       hintText: "1200",
//                       controller: TextEditingController(),
//                     ),
//                     UIHelper.verticalSpace(16.h),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               SameText(
//                                 txt: "House Number",
//                               ),
//                               UIHelper.verticalSpace(10.h),
//                               SameField(
//                                 hintText: "24",
//                                 controller: TextEditingController(),
//                               ),
//                             ],
//                           ),
//                         ),
//                         UIHelper.horizontalSpace(16.w),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               SameText(
//                                 txt: "Road",
//                               ),
//                               UIHelper.verticalSpace(10.h),
//                               SameField(
//                                 hintText: "45",
//                                 controller: TextEditingController(),
//                               ),
//                             ],
//                           ),
//                         )
//                       ],
//                     ),
//                     UIHelper.verticalSpace(16.h),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               SameText(
//                                 txt: "Neighborhood",
//                               ),
//                               UIHelper.verticalSpace(10.h),
//                               SameField(
//                                 hintText: "Santos",
//                                 controller: TextEditingController(),
//                               ),
//                             ],
//                           ),
//                         ),
//                         UIHelper.horizontalSpace(16.w),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               SameText(
//                                 txt: "Complement",
//                               ),
//                               UIHelper.verticalSpace(10.h),
//                               SameField(
//                                 hintText: "Ondolio",
//                                 controller: TextEditingController(),
//                               ),
//                             ],
//                           ),
//                         )
//                       ],
//                     ),
//                     UIHelper.verticalSpace(16.h),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               SameText(
//                                 txt: "City",
//                               ),
//                               UIHelper.verticalSpace(10.h),
//                               SameField(
//                                 hintText: "Rio",
//                                 controller: TextEditingController(),
//                               ),
//                             ],
//                           ),
//                         ),
//                         UIHelper.horizontalSpace(16.w),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               SameText(
//                                 txt: "State",
//                               ),
//                               UIHelper.verticalSpace(10.h),
//                               SameField(
//                                 hintText: "Rio de Janerio",
//                                 controller: TextEditingController(),
//                               ),
//                             ],
//                           ),
//                         )
//                       ],
//                     )
//                   ],
//                 ),
//               ),
//
//             ),
//             UIHelper.verticalSpace(24.h),
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 24),
//               child: AuthButton(text: "Save", onTap: () {
//
//               }),
//             ),
//             UIHelper.verticalSpace(30.h)
//           ],
//         ),
//       )),
//     );
//   }
// }
//
// class SameField extends StatelessWidget {
//   final String hintText;
//   final TextEditingController controller;
//
//   const SameField({
//     super.key,
//     required this.hintText,
//     required this.controller,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       height: 44.h,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(4),
//         color: Colors.transparent,
//         border: Border.all(width: 1, color: const Color(0xffe0e0e0)),
//       ),
//       padding: const EdgeInsets.symmetric(horizontal: 12),
//       alignment: Alignment.center,
//       child: TextField(
//         controller: controller,
//         style: TextFontStyle.urbanist10W400.copyWith(
//           fontSize: 14,
//           color: const Color(0xff82808F),
//         ),
//         decoration: InputDecoration(
//           isDense: true,
//           border: InputBorder.none,
//           hintText: hintText,
//           hintStyle: TextFontStyle.urbanist10W400.copyWith(
//             fontSize: 14,
//             color: const Color(0xff82808F),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
//
// class SameText extends StatelessWidget {
//   final String txt;
//   const SameText({
//     super.key,
//     required this.txt
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Text(
//       txt,
//       style: TextFontStyle.urbanist10W500.copyWith(
//           fontSize: 14, color: AppColor.c000000
//       ),
//     );
//   }
// }


import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/common_widgets/custom_textfeild.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import 'package:weslley_brito/networks/api_acess.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_icons.dart';
import '../../../../helpers/navigation_service.dart';
import 'package:image_picker/image_picker.dart' as img_picker;

class EditProfileScreen extends StatefulWidget {
  final String name,motherName, email, phoneNumber, dateOfBirth, cpf, gender, zipcode, houseNumber, road, neighborhood, complement, city, state, profilePhoto;

  const EditProfileScreen({
    super.key,
    required this.name,
    required this.motherName,
    required this.email,
    required this.phoneNumber,
    required this.dateOfBirth,
    required this.cpf,
    required this.gender,
    required this.zipcode,
    required this.houseNumber,
    required this.road,
    required this.neighborhood,
    required this.complement,
    required this.city,
    required this.state,
    required this.profilePhoto,
  });

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  TextEditingController dateController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController fullNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController cpfController = TextEditingController();
  TextEditingController motherNameController = TextEditingController();
  TextEditingController zipcodeController = TextEditingController();
  TextEditingController houseNumberController = TextEditingController();
  TextEditingController roadController = TextEditingController();
  TextEditingController neighborhoodController = TextEditingController();
  TextEditingController complementController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();

  String selectedGender = "male";
  final ImagePicker _picker = ImagePicker();
  XFile? _selectedImage;

  Future<void> _pickImage(img_picker.ImageSource source) async {
    final img_picker.XFile? pickedFile = await _picker.pickImage(source: source);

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
    fullNameController.text = widget.name;
    emailController.text = widget.email ;
    phoneNumberController.text = widget.phoneNumber ;
    dateController.text = widget.dateOfBirth ;
    cpfController.text = widget.cpf ;
    selectedGender = widget.gender ;
    motherNameController.text = widget.motherName ;
    nameController.text = widget.name ;
    zipcodeController.text = widget.zipcode ;
    houseNumberController.text = widget.houseNumber ;
    roadController.text = widget.road ;
    neighborhoodController.text = widget.neighborhood ;
    complementController.text = widget.complement ;
    cityController.text = widget.city ;
    stateController.text = widget.state ;


    ///============Data Print====================================================
    print('Email: ${widget.email }');
    print('Phone Number: ${widget.phoneNumber }');
    print('Date of Birth: ${widget.dateOfBirth }');
    print('CPF: ${widget.cpf }');
    print('Gender: ${widget.gender }');
    print('Mother Name: ${widget.motherName }');
    print('Mother Name: ${widget.name }');
    print('Zipcode: ${widget.zipcode }');
    print('House Number: ${widget.houseNumber }');
    print('Road: ${widget.road }');
    print('Neighborhood: ${widget.neighborhood }');
    print('Complement: ${widget.complement }');
    print('City: ${widget.city }');
    print('State: ${widget.state }');
    print('Profile Photo: ${widget.profilePhoto }');
  }


  void _showPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext bc) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () {
                  _pickImage(img_picker.ImageSource.gallery);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera),
                title: const Text('Camera'),
                onTap: () {
                  _pickImage(img_picker.ImageSource.camera);
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: SafeArea(
        child: Column(
          children: [
            UIHelper.verticalSpace(17.h),
            /// ================ App bar ================== ///
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      NavigationService.goBack;
                    },
                    child: SvgPicture.asset(AppIcons.appBarArrow, height: 24.h, width: 24.w),
                  ),
                  UIHelper.horizontalSpace(12.w),
                  Text(
                    "Edit Profile",
                    style: TextFontStyle.urbanist10W600.copyWith(
                      fontSize: 16.sp,
                      color: AppColor.c000000,
                    ),
                  ),
                ],
              ),
            ),
            UIHelper.verticalSpace(10.h),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [

                    UIHelper.verticalSpace(40.h),
                    /// ================== Profile Photo =================== ///
                    GestureDetector(
                      onTap: () {
                        _showPicker(context);
                      },
                      child: Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: _selectedImage != null
                                ? Image.file(
                              File(_selectedImage!.path),
                              height: 100.h,
                              width: 100.w,
                              fit: BoxFit.cover,
                            )
                                : widget.profilePhoto.isNotEmpty
                                ? Image.network(
                              widget.profilePhoto,
                              height: 100.h,
                              width: 100.w,
                              fit: BoxFit.cover,
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return Container(
                                  height: 100.h,
                                  width: 100.w,
                                  child: Center(
                                    child: CircularProgressIndicator(
                                      color: AppColor.c000000,
                                    ),
                                  ),
                                );
                              },
                              errorBuilder: (context, error, stackTrace) => Image.asset(
                                AppImages.defaultPng,
                                height: 100.h,
                                width: 100.w,
                                fit: BoxFit.cover,
                              ),
                            )
                                : Image.asset(
                              AppImages.defaultPng,
                              height: 100.h,
                              width: 100.w,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            left: 0,
                            right: 0,
                            top: 0,
                            bottom: 0,
                            child: Center(
                              child: Image.asset(
                                AppImages.blurCamera,
                                height: 24.h,
                                width: 24.w,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    UIHelper.verticalSpace(16.h),
                    Text(
                      "Change Profile Photo",
                      style: TextFontStyle.urbanist10W400.copyWith(
                        fontSize: 14.sp,
                        color: AppColor.c000000,
                      ),
                    ),
                    UIHelper.verticalSpace(32.h),
                    /// ===================== Account Information ====================== ///
                    Container(
                      color: AppColor.cFFFFFF,
                      width: double.infinity,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Account Information",
                              style: TextFontStyle.urbanist10W600.copyWith(
                                fontSize: 16.sp,
                                color: AppColor.c000000,
                              ),
                            ),
                            UIHelper.verticalSpace(18.h),
                            SameText(txt: "Full Name"),
                            UIHelper.verticalSpace(10.h),
                            SameField(
                              hintText: widget.name ,
                              controller: fullNameController,
                            ),
                            UIHelper.verticalSpace(16.h),
                            SameText(txt: "Email"),
                            UIHelper.verticalSpace(10.h),
                            SameField(
                              hintText: widget.email ,
                              controller: emailController,
                              read: true,
                            ),
                            UIHelper.verticalSpace(16.h),
                            SameText(txt: "Phone Number"),
                            UIHelper.verticalSpace(10.h),
                            SameField(
                              hintText: widget.phoneNumber ,
                              controller: phoneNumberController,
                            ),
                            UIHelper.verticalSpace(16.h),
                          ],
                        ),
                      ),
                    ),
                    UIHelper.verticalSpace(24.h),
                    /// ===================== Personal Information ====================== ///
                    Container(
                      color: AppColor.cFFFFFF,
                      width: double.infinity,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Personal Information",
                              style: TextFontStyle.urbanist10W600.copyWith(
                                fontSize: 16.sp,
                                color: AppColor.c000000,
                              ),
                            ),
                            UIHelper.verticalSpace(18.h),
                            SameText(txt: "Date of Birth"),
                            UIHelper.verticalSpace(10.h),
                            CustomTextField(
                              controller: dateController,
                              read: true,
                              rightIcon: AppIcons.calendarIcon,
                              onRightTap: () async {
                                FocusScope.of(context).requestFocus(FocusNode());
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
                              hintText: widget.dateOfBirth ,
                              fieldColor: Colors.transparent,
                              borderColor: Color(0xffebebeb),
                              height: 45.h,
                            ),
                            UIHelper.verticalSpace(16.h),
                            SameText(txt: "CPF"),
                            UIHelper.verticalSpace(10.h),
                            SameField(
                              hintText: widget.cpf ,
                              controller: cpfController,
                              read: true,
                            ),
                            UIHelper.verticalSpace(16.h),
                            SameText(txt: "Gender"),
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
                                        color: selectedGender == "male" ? Color(0xfff3effe) : Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          width: 1,
                                          color: selectedGender == "male" ? Color(0xffa037fe) : AppColor.cE8E8E8,
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          "Male",
                                          style: TextFontStyle.urbanist10W400.copyWith(
                                            fontSize: 14.sp,
                                            color: AppColor.c757575,
                                          ),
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
                                        color: selectedGender == "female" ? Color(0xfff3effe) : Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          width: 1,
                                          color: selectedGender == "female" ? Color(0xffa037fe) : AppColor.cE8E8E8,
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          "Female",
                                          style: TextFontStyle.urbanist10W400.copyWith(
                                            fontSize: 14.sp,
                                            color: AppColor.c757575,
                                          ),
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
                                        color: selectedGender == "other" ? Color(0xfff3effe) : Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          width: 1,
                                          color: selectedGender == "other" ? Color(0xffa037fe) : AppColor.cE8E8E8,
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          "Other",
                                          style: TextFontStyle.urbanist10W400.copyWith(
                                            fontSize: 14.sp,
                                            color: AppColor.c757575,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            UIHelper.verticalSpace(16.h),
                            SameText(txt: "Mother's Name"),
                            UIHelper.verticalSpace(10.h),
                            SameField(
                              hintText: widget.motherName ,
                              controller: motherNameController,
                            ),
                            UIHelper.verticalSpace(16.h),
                          ],
                        ),
                      ),
                    ),
                    UIHelper.verticalSpace(24.h),
                    /// =============== Address Information ================== ///
                    Container(
                      color: AppColor.cFFFFFF,
                      width: double.infinity,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Address Information",
                              style: TextFontStyle.urbanist10W600.copyWith(
                                fontSize: 16.sp,
                                color: AppColor.c000000,
                              ),
                            ),
                            UIHelper.verticalSpace(18.h),
                            SameText(txt: "Zipcode"),
                            UIHelper.verticalSpace(10.h),
                            SameField(
                              hintText: widget.zipcode ,
                              controller: zipcodeController,
                            ),
                            UIHelper.verticalSpace(16.h),
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SameText(txt: "House Number"),
                                      UIHelper.verticalSpace(10.h),
                                      SameField(
                                        hintText: widget.houseNumber ,
                                        controller: houseNumberController,
                                      ),
                                    ],
                                  ),
                                ),
                                UIHelper.horizontalSpace(16.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SameText(txt: "Road"),
                                      UIHelper.verticalSpace(10.h),
                                      SameField(
                                        hintText: widget.road ,
                                        controller: roadController,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            UIHelper.verticalSpace(16.h),
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SameText(txt: "Neighborhood"),
                                      UIHelper.verticalSpace(10.h),
                                      SameField(
                                        hintText: widget.neighborhood ,
                                        controller: neighborhoodController,
                                      ),
                                    ],
                                  ),
                                ),
                                UIHelper.horizontalSpace(16.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SameText(txt: "Complement"),
                                      UIHelper.verticalSpace(10.h),
                                      SameField(
                                        hintText: widget.complement ,
                                        controller: complementController,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            UIHelper.verticalSpace(16.h),
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SameText(txt: "City"),
                                      UIHelper.verticalSpace(10.h),
                                      SameField(
                                        hintText: widget.city ,
                                        controller: cityController,
                                      ),
                                    ],
                                  ),
                                ),
                                UIHelper.horizontalSpace(16.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SameText(txt: "State"),
                                      UIHelper.verticalSpace(10.h),
                                      SameField(
                                        hintText: widget.state ,
                                        controller: stateController,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    UIHelper.verticalSpace(24.h),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: AuthButton(
                        text: "Save",
                        onTap: () async {
                          try {

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Profile Update...')),
                            );


                            // File? profilePhotoFile;
                            // if (_selectedImage != null) {
                            //   profilePhotoFile = File(_selectedImage!.path);
                            // } else {
                            //   profilePhotoFile = File(widget.profilePhoto);
                            // }

                            XFile? avatarFile = _selectedImage ?? XFile('');

                            bool success = await postUpdateEditProfileRxObj.patientEditProfileApi(
                              name: fullNameController.text.isEmpty? widget.name : fullNameController.text,
                              email: emailController.text,
                              phone: phoneNumberController.text,
                              date_of_birth: DateTime.parse(dateController.text).toIso8601String().substring(0, 10),
                              cpf: cpfController.text,
                              gender: selectedGender,
                              mother_name: motherNameController.text,
                              zipcode: zipcodeController.text,
                              house_number: houseNumberController.text,
                              road: roadController.text,
                              neighborhood: neighborhoodController.text,
                              complement: complementController.text,
                              city: cityController.text,
                              state: stateController.text,
                              profile_photo: avatarFile,
                            );

                            if (success) {

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Profile Update successfully')),
                              );

                              NavigationService.goBack;
                            } else {

                            }
                          } catch (e) {

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Profile Update Problem $e')),
                            );
                            print('Update Problem: $e');
                          }



                          print('Name: ${nameController.text}');
                          print('Full Name: ${fullNameController.text}');
                          print('Email: ${emailController.text}');
                          print('Phone Number: ${phoneNumberController.text}');
                          print('Date of Birth: ${dateController.text}');
                          print('CPF: ${cpfController.text}');
                          print('Gender: $selectedGender');
                          print('Mother Name: ${motherNameController.text}');
                          print('Zipcode: ${zipcodeController.text}');
                          print('House Number: ${houseNumberController.text}');
                          print('Road: ${roadController.text}');
                          print('Neighborhood: ${neighborhoodController.text}');
                          print('Complement: ${complementController.text}');
                          print('City: ${cityController.text}');
                          print('State: ${stateController.text}');
                          print('Profile Photo: ${_selectedImage?.path ?? widget.profilePhoto}');
                        },
                      ),
                    ),
                    UIHelper.verticalSpace(30.h),
                  ],
                ),
              ),
            ),
          ],
        )
      ),
    );
  }
}

class SameField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final bool? read;

  const SameField({
    super.key,
    required this.hintText,
    required this.controller,
    this.read
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 44.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: Colors.transparent,
        border: Border.all(width: 1, color: const Color(0xffe0e0e0)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      alignment: Alignment.center,
      child: TextField(
        controller: controller,
        style: TextFontStyle.urbanist10W400.copyWith(
          fontSize: 14.sp,
          color: const Color(0xff82808F),
        ),
        readOnly: read == true? true : false,
        decoration: InputDecoration(
          isDense: true,
          border: InputBorder.none,
          hintText: hintText,
          hintStyle: TextFontStyle.urbanist10W400.copyWith(
            fontSize: 14.sp,
            color: const Color(0xff82808F),
          ),
        ),
      ),
    );
  }
}

class SameText extends StatelessWidget {
  final String txt;
  const SameText({
    super.key,
    required this.txt,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      txt,
      style: TextFontStyle.urbanist10W500.copyWith(
        fontSize: 14.sp,
        color: AppColor.c000000,
      ),
    );
  }
}