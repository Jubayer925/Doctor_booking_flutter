// import 'dart:developer';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:weslley_brito/assets_helper/app_colors.dart';
// import 'package:weslley_brito/assets_helper/app_image.dart';
// import 'package:weslley_brito/features/client/profile/model/patient_profile_details_model.dart';
// import 'package:weslley_brito/helpers/all_routes.dart';
// import 'package:weslley_brito/helpers/ui_helpers.dart';
// import 'package:weslley_brito/networks/api_acess.dart';
// import '../../../../assets_helper/app_fonts.dart';
// import '../../../../assets_helper/app_icons.dart';
// import '../../../../helpers/navigation_service.dart';
//
// class ProfileDetailsScreen extends StatefulWidget {
//   const ProfileDetailsScreen({super.key});
//
//   @override
//   State<ProfileDetailsScreen> createState() => _ProfileDetailsScreenState();
// }
//
// class _ProfileDetailsScreenState extends State<ProfileDetailsScreen> {
//
//   var selectedGender = "male";
//
//
//   @override
//
//   void initState()
//   {
//     getPatientProfileDetailsApiObj.patientProfileScreenGetApi();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//
//     return Scaffold(
//       backgroundColor: AppColor.cf7f7f7,
//       body: SafeArea(child: SingleChildScrollView(
//         child: StreamBuilder<PatientProfileDetailsModel>(
//
//           stream: getPatientProfileDetailsApiObj.dataFetcher,
//           builder: (context, snapshot) {
//
//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return const Center(child: CircularProgressIndicator());
//             }
//
//             if (snapshot.hasError) {
//               return Center(child: Text('Error: ${snapshot.error}'));
//             }
//
//             if (!snapshot.hasData || snapshot.data?.data == null) {
//               return const Center(child: Text('No profile data available.'));
//             }
//
//             // Extract data from snapshot
//             var profileData = snapshot.data!.data;
//             var userInfo = profileData?.userInformation;
//             var personalInfo = profileData?.personalInformation;
//             var addressInfo = profileData?.addressInformation;
//             var fileUpload = profileData?.fileUpload;
//
//
//
//             return Column(
//               children: [
//                 UIHelper.verticalSpace(17.h),
//
//                 /// ================ App bar ================== ///
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 24),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Row(
//                         children: [
//                           GestureDetector(
//                               onTap: () {
//                                 NavigationService.goBack;
//                               },
//                               child: SvgPicture.asset(AppIcons.appBarArrow, height: 24.h, width: 24.w,)),
//                           UIHelper.horizontalSpace(12.w),
//                           Text(
//                             "Profile Details",
//                             style: TextFontStyle.urbanist10W600.copyWith(
//                               fontSize: 16,
//                               color: AppColor.c000000,
//                             ),
//                           )
//                         ],
//                       ),
//                       GestureDetector(
//                         onTap: () {
//                           NavigationService.navigateTo(Routes.editProfileScreen);
//                         },
//                           child: Image.asset(AppImages.penEdit, height: 18.h, width: 18.w,)
//                       )
//                     ],
//                   ),
//                 ),
//                 UIHelper.verticalSpace(50.h),
//
//                 /// ================== profile photo =================== ///
//                 ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.asset(AppImages.avatar2, height: 100.h, width: 100.w,),),
//                 UIHelper.verticalSpace(65.h),
//
//                 /// ===================== Account Information ====================== ///
//                 Container(
//                   color: AppColor.cFFFFFF,
//                   width: double.infinity,
//                   child: Padding(padding: EdgeInsets.symmetric(horizontal: 24, vertical: 18),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                             "Account Information",
//                           style: TextFontStyle.urbanist10W600.copyWith(
//                             fontSize: 16, color: AppColor.c000000
//                           ),
//                         ),
//                         UIHelper.verticalSpace(18.h),
//                         SameText(
//                           txt: "Full Name",
//                         ),
//                         UIHelper.verticalSpace(10.h),
//                         SameContainer(
//                           text: "Elizabeth Olsen",
//                         ),
//                         UIHelper.verticalSpace(16.h),
//                         SameText(
//                           txt: "Email",
//                         ),
//                         UIHelper.verticalSpace(10.h),
//                         SameContainer(
//                           text: "email@email.com",
//                         ),
//                         UIHelper.verticalSpace(16.h),
//                         SameText(
//                           txt: "Phone Number",
//                         ),
//                         UIHelper.verticalSpace(10.h),
//                         SameContainer(
//                           text: "+8801403455479",
//                         ),
//                         UIHelper.verticalSpace(16.h),
//                       ],
//                     ),
//                   ),
//
//                 ),
//                 UIHelper.verticalSpace(24.h),
//                 /// ===================== Account Information ====================== ///
//
//                 Container(
//                   color: AppColor.cFFFFFF,
//                   width: double.infinity,
//                   child: Padding(padding: EdgeInsets.symmetric(horizontal: 24, vertical: 18),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           "Personal Information",
//                           style: TextFontStyle.urbanist10W600.copyWith(
//                               fontSize: 16, color: AppColor.c000000
//                           ),
//                         ),
//                         UIHelper.verticalSpace(18.h),
//                         SameText(
//                           txt: "Date of Birth",
//                         ),
//                         UIHelper.verticalSpace(10.h),
//                         SameContainer(
//                           text: "5-11-2000",
//                         ),
//                         UIHelper.verticalSpace(16.h),
//                         SameText(
//                           txt: "Codastro de Pessoas Fisicas (CPF)",
//                         ),
//                         UIHelper.verticalSpace(10.h),
//                         SameContainer(
//                           text: "999.99.9999",
//                         ),
//                         UIHelper.verticalSpace(16.h),
//                         Text(
//                           "Gender",
//                           style: TextFontStyle.urbanist10W500
//                               .copyWith(fontSize: 16, color: AppColor.c071431),
//                         ),
//                         UIHelper.verticalSpace(8.h),
//                         Row(
//                           children: [
//                             Expanded(
//                               child: GestureDetector(
//                                 onTap: () {
//                                   setState(() {
//                                     selectedGender = "male";
//                                   });
//                                 },
//                                 child: Container(
//                                   height: 46.h,
//                                   width: double.infinity,
//                                   decoration: BoxDecoration(
//                                       color: selectedGender == "male"
//                                           ? Color(0xfff3effe)
//                                           : Colors.white,
//                                       borderRadius: BorderRadius.circular(12),
//                                       border: Border.all(
//                                           width: 1,
//                                           color: selectedGender == "male"
//                                               ? Color(0xffa037fe)
//                                               : AppColor.cE8E8E8)),
//                                   child: Center(
//                                     child: Text(
//                                       "Male",
//                                       style: TextFontStyle.urbanist10W400.copyWith(
//                                           fontSize: 14, color: AppColor.c757575),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             UIHelper.horizontalSpace(8.w),
//                             Expanded(
//                               child: GestureDetector(
//                                 onTap: () {
//                                   setState(() {
//                                     selectedGender = "female";
//                                   });
//                                 },
//                                 child: Container(
//                                   height: 46.h,
//                                   width: double.infinity,
//                                   decoration: BoxDecoration(
//                                       color: selectedGender == "female"
//                                           ? Color(0xfff3effe)
//                                           : Colors.white,
//                                       borderRadius: BorderRadius.circular(12),
//                                       border: Border.all(
//                                           width: 1,
//                                           color: selectedGender == "female"
//                                               ? Color(0xffa037fe)
//                                               : AppColor.cE8E8E8)),
//                                   child: Center(
//                                     child: Text(
//                                       "Female",
//                                       style: TextFontStyle.urbanist10W400.copyWith(
//                                           fontSize: 14, color: AppColor.c757575),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             UIHelper.horizontalSpace(8.w),
//                             Expanded(
//                               child: GestureDetector(
//                                 onTap: () {
//                                   setState(() {
//                                     selectedGender = "other";
//                                   });
//                                 },
//                                 child: Container(
//                                   height: 46.h,
//                                   width: double.infinity,
//                                   decoration: BoxDecoration(
//                                       color: selectedGender == "other"
//                                           ? Color(0xfff3effe)
//                                           : Colors.white,
//                                       borderRadius: BorderRadius.circular(12),
//                                       border: Border.all(
//                                           width: 1,
//                                           color: selectedGender == "other"
//                                               ? Color(0xffa037fe)
//                                               : AppColor.cE8E8E8)),
//                                   child: Center(
//                                     child: Text(
//                                       "Other",
//                                       style: TextFontStyle.urbanist10W400.copyWith(
//                                           fontSize: 14, color: AppColor.c757575),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             UIHelper.horizontalSpace(8.w),
//                           ],
//                         ),
//                         UIHelper.verticalSpace(16.h),
//                         SameText(
//                           txt: "Mother\s Name",
//                         ),
//                         UIHelper.verticalSpace(10.h),
//                         SameContainer(
//                           text: "Ma Armelia",
//                         ),
//                         UIHelper.verticalSpace(16.h),
//                       ],
//                     ),
//                   ),
//
//                 ),
//                 UIHelper.verticalSpace(24.h),
//                 /// =============== Address Information ================== ///
//                 Container(
//                   color: AppColor.cFFFFFF,
//                   width: double.infinity,
//                   child: Padding(padding: EdgeInsets.symmetric(horizontal: 24, vertical: 18),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           "Address Information",
//                           style: TextFontStyle.urbanist10W600.copyWith(
//                               fontSize: 16, color: AppColor.c000000
//                           ),
//                         ),
//                         UIHelper.verticalSpace(18.h),
//                         SameText(
//                           txt: "Zipcode",
//                         ),
//                         UIHelper.verticalSpace(10.h),
//                         SameContainer(
//                           text: "1200",
//                         ),
//                         UIHelper.verticalSpace(16.h),
//                         Row(
//                           children: [
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   SameText(
//                                     txt: "House Number",
//                                   ),
//                                   UIHelper.verticalSpace(10.h),
//                                   SameContainer(
//                                     text: "24",
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             UIHelper.horizontalSpace(16.w),
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   SameText(
//                                     txt: "Road",
//                                   ),
//                                   UIHelper.verticalSpace(10.h),
//                                   SameContainer(
//                                     text: "45",
//                                   ),
//                                 ],
//                               ),
//                             )
//                           ],
//                         ),
//                         UIHelper.verticalSpace(16.h),
//                         Row(
//                           children: [
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   SameText(
//                                     txt: "Neighborhood",
//                                   ),
//                                   UIHelper.verticalSpace(10.h),
//                                   SameContainer(
//                                     text: "Santos",
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             UIHelper.horizontalSpace(16.w),
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   SameText(
//                                     txt: "Complement",
//                                   ),
//                                   UIHelper.verticalSpace(10.h),
//                                   SameContainer(
//                                     text: "Ondolio",
//                                   ),
//                                 ],
//                               ),
//                             )
//                           ],
//                         ),
//                         UIHelper.verticalSpace(16.h),
//                         Row(
//                           children: [
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   SameText(
//                                     txt: "City",
//                                   ),
//                                   UIHelper.verticalSpace(10.h),
//                                   SameContainer(
//                                     text: "Rio",
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             UIHelper.horizontalSpace(16.w),
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   SameText(
//                                     txt: "State",
//                                   ),
//                                   UIHelper.verticalSpace(10.h),
//                                   SameContainer(
//                                     text: "Rio de Janerio",
//                                   ),
//                                 ],
//                               ),
//                             )
//                           ],
//                         )
//                       ],
//                     ),
//                   ),
//
//                 ),
//               ],
//             );
//           }
//         ),
//       )),
//     );
//   }
// }
//
// class SameContainer extends StatelessWidget {
//   final dynamic text;
//   const SameContainer({
//     super.key,
//     required this.text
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
//         border: Border.all(width: 1, color: Color(0xffe0e0e0))
//       ),
//       child: Center(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 12),
//           child: Row(
//             children: [
//               Text(
//                 text,
//                 style: TextFontStyle.urbanist10W400.copyWith(
//                     fontSize: 14, color: Color(0xff82808F)
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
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

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import 'package:weslley_brito/features/client/profile/model/patient_details_screen_model/patient_profile_details_model.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import 'package:weslley_brito/networks/api_acess.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_icons.dart';
import '../../../../helpers/navigation_service.dart';

class ProfileDetailsScreen extends StatefulWidget {
  const ProfileDetailsScreen({super.key});

  @override
  State<ProfileDetailsScreen> createState() => _ProfileDetailsScreenState();
}

class _ProfileDetailsScreenState extends State<ProfileDetailsScreen> {
  String? selectedGender;

  @override
  void initState() {
    getPatientProfileDetailsApiObj.patientProfileScreenGetApi();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: SafeArea(
          child: StreamBuilder<PatientProfileDetailsModel>(
              stream: getPatientProfileDetailsApiObj.dataFetcher,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }

                if (!snapshot.hasData || snapshot.data?.data == null) {
                  return const Center(child: Text('No profile data available.'));
                }

                // Extract data from snapshot
                var profileData = snapshot.data!.data;
                var userInfo = profileData?.userInformation;
                var personalInfo = profileData?.personalInformation;
                var addressInfo = profileData?.addressInformation;
                var fileUpload = profileData?.fileUpload;

                return Column(
                  children: [

                    UIHelper.verticalSpace(17.h),

                    /// ================ App bar ================== ///
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              GestureDetector(
                                  onTap: () {
                                    NavigationService.goBack;
                                  },
                                  child: SvgPicture.asset(
                                    AppIcons.appBarArrow,
                                    height: 24.h,
                                    width: 24.w,
                                  )),
                              UIHelper.horizontalSpace(12.w),
                              Text(
                                "Profile Details",
                                style: TextFontStyle.urbanist10W600.copyWith(
                                  fontSize: 16.sp,
                                  color: AppColor.c000000,
                                ),
                              )
                            ],
                          ),
                          GestureDetector(
                              onTap: () {
                                NavigationService.navigateToWithArgs(
                                  Routes.editProfileScreen,
                                  {
                                    // Account Information
                                    'name':userInfo?.name?? 'name',
                                    'motherName': personalInfo?.motherName ?? 'motherName',
                                    'email': userInfo?.email ?? 'email',
                                    'phoneNumber': userInfo?.phoneNumber ?? "phoneNumber",
                                    // Personal Information
                                    'dateOfBirth': personalInfo?.dateOfBirth != null
                                        ? "${personalInfo!.dateOfBirth.toString().split(' ')[0]}"
                                        : 'N/A',
                                    'cpf': personalInfo?.cpf ?? 'cpf',
                                    'gender': personalInfo?.gender ?? selectedGender ?? 'gender',

                                    // Address Information
                                    'zipcode': addressInfo?.zipcode ?? 'zipcode',
                                    'houseNumber': addressInfo?.houseNumber ?? 'houseNumber',
                                    'road': addressInfo?.road ?? 'N/A',
                                    'neighborhood': addressInfo?.neighborhood ?? 'neighborhood',
                                    'complement': addressInfo?.complement ?? 'complement',
                                    'city': addressInfo?.city ?? 'city',
                                    'state': addressInfo?.state ?? 'state',
                                    // Profile Photo
                                    'profilePhoto': fileUpload?.profilePhoto ?? 'profilePhoto',
                                  },
                                );
                              },
                              child: Image.asset(
                                AppImages.penEdit,
                                height: 18.h,
                                width: 18.w,
                              ))
                        ],
                      ),
                    ),
                    UIHelper.verticalSpace(10.h),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [

                            UIHelper.verticalSpace(40.h),

                            /// ================== profile photo =================== ///
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: fileUpload?.profilePhoto != null
                                  ? Image.network(
                                fileUpload!.profilePhoto,
                                height: 100.h,
                                width: 100.w,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    Image.asset(
                                      AppImages.defaultPng,
                                      height: 100.h,
                                      width: 100.w,
                                    ),
                              )
                                  : Image.asset(
                                AppImages.defaultPng,
                                height: 100.h,
                                width: 100.w,
                              ),
                            ),
                            UIHelper.verticalSpace(65.h),

                            /// ===================== Account Information ====================== ///
                            Container(
                              color: AppColor.cFFFFFF,
                              width: double.infinity,
                              child: Padding(
                                padding:
                                EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Account Information",
                                      style: TextFontStyle.urbanist10W600.copyWith(
                                          fontSize: 16.sp, color: AppColor.c000000),
                                    ),
                                    UIHelper.verticalSpace(18.h),
                                    SameText(
                                      txt: "Full Name",
                                    ),
                                    UIHelper.verticalSpace(10.h),
                                    SameContainer(
                                      text: userInfo?.name ?? "N/A",
                                    ),
                                    UIHelper.verticalSpace(16.h),
                                    SameText(
                                      txt: "Email",
                                    ),
                                    UIHelper.verticalSpace(10.h),
                                    SameContainer(text: userInfo?.email ?? "N/A"),
                                    UIHelper.verticalSpace(16.h),
                                    SameText(
                                      txt: "Phone Number",
                                    ),
                                    UIHelper.verticalSpace(10.h),
                                    SameContainer(text: userInfo?.phoneNumber ?? "N/A"),
                                    UIHelper.verticalSpace(16.h),
                                  ],
                                ),
                              ),
                            ),
                            UIHelper.verticalSpace(24.h),

                            /// ===================== Account Information ====================== ///

                            Container(
                              color: AppColor.cFFFFFF,
                              width: double.infinity,
                              child: Padding(
                                padding:
                                EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Personal Information",
                                      style: TextFontStyle.urbanist10W600.copyWith(
                                          fontSize: 16.sp, color: AppColor.c000000),
                                    ),
                                    UIHelper.verticalSpace(18.h),
                                    SameText(
                                      txt: "Date of Birth",
                                    ),
                                    UIHelper.verticalSpace(10.h),
                                    SameContainer(text: personalInfo?.dateOfBirth ?? "N/A"),
                                    UIHelper.verticalSpace(16.h),
                                    SameText(
                                      txt: "Codastro de Pessoas Fisicas (CPF)",
                                    ),
                                    UIHelper.verticalSpace(10.h),
                                    SameContainer(
                                      text: personalInfo?.cpf ?? "N?A",
                                    ),
                                    UIHelper.verticalSpace(16.h),
                                    Text(
                                      "Gender",
                                      style: TextFontStyle.urbanist10W500.copyWith(
                                          fontSize: 16.sp, color: AppColor.c071431),
                                    ),
                                    UIHelper.verticalSpace(8.h),
                                    Builder(
                                      builder: (context) {

                                        if (selectedGender == null && personalInfo?.gender != null) {
                                          selectedGender = personalInfo!.gender;
                                        }
                                        return Row(
                                          children: [
                                            Expanded(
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
                                            UIHelper.horizontalSpace(8.w),
                                            Expanded(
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
                                            UIHelper.horizontalSpace(8.w),
                                            Expanded(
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
                                            UIHelper.horizontalSpace(8.w),
                                          ],
                                        );
                                      },
                                    ),
                                    UIHelper.verticalSpace(16.h),
                                    SameText(
                                      txt: "Mother\s Name",
                                    ),
                                    UIHelper.verticalSpace(10.h),
                                    SameContainer(
                                      text: personalInfo?.motherName ?? "N/A",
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
                                padding:
                                EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Address Information",
                                      style: TextFontStyle.urbanist10W600.copyWith(
                                          fontSize: 16.sp, color: AppColor.c000000),
                                    ),
                                    UIHelper.verticalSpace(18.h),
                                    SameText(
                                      txt: "Zipcode",
                                    ),
                                    UIHelper.verticalSpace(10.h),
                                    SameContainer(
                                      text: addressInfo?.zipcode ?? "N/A",
                                    ),
                                    UIHelper.verticalSpace(16.h),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              SameText(
                                                txt: "House Number",
                                              ),
                                              UIHelper.verticalSpace(10.h),
                                              SameContainer(text: addressInfo?.houseNumber ?? "N/A"),
                                            ],
                                          ),
                                        ),
                                        UIHelper.horizontalSpace(16.w),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              SameText(
                                                txt: "Road",
                                              ),
                                              UIHelper.verticalSpace(10.h),
                                              SameContainer(text: addressInfo?.road ?? "N/A"),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                    UIHelper.verticalSpace(16.h),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              SameText(
                                                txt: "Neighborhood",
                                              ),
                                              UIHelper.verticalSpace(10.h),
                                              SameContainer(text: addressInfo?.neighborhood ?? "N/A"),
                                            ],
                                          ),
                                        ),
                                        UIHelper.horizontalSpace(16.w),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              SameText(
                                                txt: "Complement",
                                              ),
                                              UIHelper.verticalSpace(10.h),
                                              SameContainer(text: addressInfo?.complement ?? "N/A"),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                    UIHelper.verticalSpace(16.h),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              SameText(
                                                txt: "City",
                                              ),
                                              UIHelper.verticalSpace(10.h),
                                              SameContainer(text: addressInfo?.city ?? "N/A"),
                                            ],
                                          ),
                                        ),
                                        UIHelper.horizontalSpace(16.w),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              SameText(
                                                txt: "State",
                                              ),
                                              UIHelper.verticalSpace(10.h),
                                              SameContainer(text: addressInfo?.state ?? "N/A"),
                                            ],
                                          ),
                                        )
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                );
              })
      ),
    );
  }
}

class SameContainer extends StatelessWidget {
  final dynamic text;
  const SameContainer({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 44.h,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: Colors.transparent,
          border: Border.all(width: 1, color: Color(0xffe0e0e0))),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Text(
                text,
                style: TextFontStyle.urbanist10W400
                    .copyWith(fontSize: 14.sp, color: Color(0xff82808F)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SameText extends StatelessWidget {
  final String txt;
  const SameText({super.key, required this.txt});

  @override
  Widget build(BuildContext context) {
    return Text(
      txt,
      style: TextFontStyle.urbanist10W500
          .copyWith(fontSize: 14.sp, color: AppColor.c000000),
    );
  }
}
