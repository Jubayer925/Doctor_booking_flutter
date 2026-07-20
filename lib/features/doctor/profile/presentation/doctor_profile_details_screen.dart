// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:weslley_brito/assets_helper/app_colors.dart';
// import 'package:weslley_brito/assets_helper/app_image.dart';
// import 'package:weslley_brito/features/doctor/profile/model_data/doctor_profile_details_model_data/doctor_profile_details_model.dart';
// import 'package:weslley_brito/helpers/all_routes.dart';
// import 'package:weslley_brito/helpers/ui_helpers.dart';
// import 'package:weslley_brito/networks/api_acess.dart';
// import '../../../../assets_helper/app_fonts.dart';
// import '../../../../assets_helper/app_icons.dart';
// import '../../../../helpers/navigation_service.dart';
//
// class DoctorProfileDetailsScreen extends StatefulWidget {
//   const DoctorProfileDetailsScreen({super.key});
//
//   @override
//   State<DoctorProfileDetailsScreen> createState() =>
//       _DoctorProfileDetailsScreenState();
// }
//
// class _DoctorProfileDetailsScreenState
//     extends State<DoctorProfileDetailsScreen> {
//   var selectedGender = "male";
//   var serve = "individual";
//
//   @override
//   void initState() {
//     getDoctorProfileDetailsRxObj.doctorProfileScreenGetApi();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColor.cf7f7f7,
//       body: SafeArea(
//           child: SingleChildScrollView(
//         child: StreamBuilder<DoctorProfileDetailsModel>(
//             stream: getDoctorProfileDetailsRxObj.dataFetcher,
//             builder: (context, snapshot) {
//               if (snapshot.connectionState == ConnectionState.waiting) {
//                 return const Center(child: CircularProgressIndicator());
//               }
//
//               if (snapshot.hasError) {
//                 return Center(child: Text('Error: ${snapshot.error}'));
//               }
//
//               if (!snapshot.hasData || snapshot.data?.data == null) {
//                 return const Center(child: Text('No profile data available.'));
//               }
//
//               var profileData = snapshot.data!.data;
//               var accountInformation = profileData?.accountInformation;
//               var addressInformation = profileData?.addressInformation;
//               var financialInformation = profileData?.financialInformation;
//               var legalInformation = profileData?.legalInformation;
//               var medicalInformation = profileData?.medicalInformation;
//               var personalInformation = profileData?.personalInformation;
//
//               return Column(
//                 children: [
//                   UIHelper.verticalSpace(17.h),
//
//                   /// ================ App bar ================== ///
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 24),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Row(
//                           children: [
//                             GestureDetector(
//                                 onTap: () {
//                                   NavigationService.goBack;
//                                 },
//                                 child: SvgPicture.asset(
//                                   AppIcons.appBarArrow,
//                                   height: 24.h,
//                                   width: 24.w,
//                                 )),
//                             UIHelper.horizontalSpace(12.w),
//                             Text(
//                               "Profile Details",
//                               style: TextFontStyle.urbanist10W600.copyWith(
//                                 fontSize: 16,
//                                 color: AppColor.c000000,
//                               ),
//                             )
//                           ],
//                         ),
//                         GestureDetector(
//                             onTap: () {
//                               NavigationService.navigateTo(
//                                   Routes.doctorEditProfileScreen);
//                             },
//                             child: Image.asset(
//                               AppImages.penEdit,
//                               height: 18.h,
//                               width: 18.w,
//                             ))
//                       ],
//                     ),
//                   ),
//                   UIHelper.verticalSpace(50.h),
//
//                   /// ================== profile photo =================== ///
//                   ClipRRect(
//                     borderRadius: BorderRadius.circular(12),
//                     child: Image.asset(
//                       AppImages.doctorAvatar,
//                       height: 100.h,
//                       width: 100.w,
//                     ),
//                   ),
//                   UIHelper.verticalSpace(65.h),
//
//                   /// ===================== Account Information ====================== ///
//                   Container(
//                     color: AppColor.cFFFFFF,
//                     width: double.infinity,
//                     child: Padding(
//                       padding:
//                           EdgeInsets.symmetric(horizontal: 24, vertical: 18),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             "Account Information",
//                             style: TextFontStyle.urbanist10W600.copyWith(
//                                 fontSize: 16, color: AppColor.c000000),
//                           ),
//                           UIHelper.verticalSpace(18.h),
//                           SameText(
//                             txt: "Full Name",
//                           ),
//                           UIHelper.verticalSpace(10.h),
//                           SameContainer(
//                             text: "Elizabeth Olsen",
//                           ),
//                           UIHelper.verticalSpace(16.h),
//                           SameText(
//                             txt: "Email",
//                           ),
//                           UIHelper.verticalSpace(10.h),
//                           SameContainer(
//                             text: "email@email.com",
//                           ),
//                           UIHelper.verticalSpace(16.h),
//                           SameText(
//                             txt: "Phone Number",
//                           ),
//                           UIHelper.verticalSpace(10.h),
//                           SameContainer(
//                             text: "+8801403455479",
//                           ),
//                           UIHelper.verticalSpace(16.h),
//                         ],
//                       ),
//                     ),
//                   ),
//                   UIHelper.verticalSpace(24.h),
//
//                   /// ===================== Personal Information ====================== ///
//
//                   Container(
//                     color: AppColor.cFFFFFF,
//                     width: double.infinity,
//                     child: Padding(
//                       padding:
//                           EdgeInsets.symmetric(horizontal: 24, vertical: 18),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             "Personal Information",
//                             style: TextFontStyle.urbanist10W600.copyWith(
//                                 fontSize: 16, color: AppColor.c000000),
//                           ),
//                           UIHelper.verticalSpace(18.h),
//                           SameText(
//                             txt: "Date of Birth",
//                           ),
//                           UIHelper.verticalSpace(10.h),
//                           SameContainer(
//                             text: "5-11-2000",
//                           ),
//                           UIHelper.verticalSpace(16.h),
//                           SameText(
//                             txt: "Codastro de Pessoas Fisicas (CPF)",
//                           ),
//                           UIHelper.verticalSpace(10.h),
//                           SameContainer(
//                             text: "999.99.9999",
//                           ),
//                           UIHelper.verticalSpace(16.h),
//                           Text(
//                             "Gender",
//                             style: TextFontStyle.urbanist10W500.copyWith(
//                                 fontSize: 16, color: AppColor.c071431),
//                           ),
//                           UIHelper.verticalSpace(8.h),
//                           Row(
//                             children: [
//                               Expanded(
//                                 child: GestureDetector(
//                                   onTap: () {
//                                     setState(() {
//                                       selectedGender = "male";
//                                     });
//                                   },
//                                   child: Container(
//                                     height: 46.h,
//                                     width: double.infinity,
//                                     decoration: BoxDecoration(
//                                         color: selectedGender == "male"
//                                             ? Color(0xfff3effe)
//                                             : Colors.white,
//                                         borderRadius: BorderRadius.circular(12),
//                                         border: Border.all(
//                                             width: 1,
//                                             color: selectedGender == "male"
//                                                 ? Color(0xffa037fe)
//                                                 : AppColor.cE8E8E8)),
//                                     child: Center(
//                                       child: Text(
//                                         "Male",
//                                         style: TextFontStyle.urbanist10W400
//                                             .copyWith(
//                                                 fontSize: 14,
//                                                 color: AppColor.c757575),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               UIHelper.horizontalSpace(8.w),
//                               Expanded(
//                                 child: GestureDetector(
//                                   onTap: () {
//                                     setState(() {
//                                       selectedGender = "female";
//                                     });
//                                   },
//                                   child: Container(
//                                     height: 46.h,
//                                     width: double.infinity,
//                                     decoration: BoxDecoration(
//                                         color: selectedGender == "female"
//                                             ? Color(0xfff3effe)
//                                             : Colors.white,
//                                         borderRadius: BorderRadius.circular(12),
//                                         border: Border.all(
//                                             width: 1,
//                                             color: selectedGender == "female"
//                                                 ? Color(0xffa037fe)
//                                                 : AppColor.cE8E8E8)),
//                                     child: Center(
//                                       child: Text(
//                                         "Female",
//                                         style: TextFontStyle.urbanist10W400
//                                             .copyWith(
//                                                 fontSize: 14,
//                                                 color: AppColor.c757575),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               UIHelper.horizontalSpace(8.w),
//                               Expanded(
//                                 child: GestureDetector(
//                                   onTap: () {
//                                     setState(() {
//                                       selectedGender = "other";
//                                     });
//                                   },
//                                   child: Container(
//                                     height: 46.h,
//                                     width: double.infinity,
//                                     decoration: BoxDecoration(
//                                         color: selectedGender == "other"
//                                             ? Color(0xfff3effe)
//                                             : Colors.white,
//                                         borderRadius: BorderRadius.circular(12),
//                                         border: Border.all(
//                                             width: 1,
//                                             color: selectedGender == "other"
//                                                 ? Color(0xffa037fe)
//                                                 : AppColor.cE8E8E8)),
//                                     child: Center(
//                                       child: Text(
//                                         "Other",
//                                         style: TextFontStyle.urbanist10W400
//                                             .copyWith(
//                                                 fontSize: 14,
//                                                 color: AppColor.c757575),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               UIHelper.horizontalSpace(8.w),
//                             ],
//                           ),
//                           UIHelper.verticalSpace(16.h),
//                           Text(
//                             "I’ll serve as?",
//                             style: TextFontStyle.urbanist10W500.copyWith(
//                                 fontSize: 16, color: AppColor.c071431),
//                           ),
//                           UIHelper.verticalSpace(8.h),
//                           Row(
//                             children: [
//                               Expanded(
//                                 child: GestureDetector(
//                                   onTap: () {
//                                     setState(() {
//                                       serve = "individual";
//                                     });
//                                   },
//                                   child: Container(
//                                     height: 46.h,
//                                     width: double.infinity,
//                                     decoration: BoxDecoration(
//                                         color: serve == "individual"
//                                             ? Color(0xfff3effe)
//                                             : Colors.white,
//                                         borderRadius: BorderRadius.circular(12),
//                                         border: Border.all(
//                                             width: 1,
//                                             color: serve == "individual"
//                                                 ? Color(0xffa037fe)
//                                                 : AppColor.cE8E8E8)),
//                                     child: Center(
//                                       child: Text(
//                                         "Individual",
//                                         style: TextFontStyle.urbanist10W400
//                                             .copyWith(
//                                                 fontSize: 14,
//                                                 color: AppColor.c757575),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               UIHelper.horizontalSpace(8.w),
//                               Expanded(
//                                 child: GestureDetector(
//                                   onTap: () {
//                                     setState(() {
//                                       serve = "legal";
//                                     });
//                                   },
//                                   child: Container(
//                                     height: 46.h,
//                                     width: double.infinity,
//                                     decoration: BoxDecoration(
//                                         color: serve == "legal"
//                                             ? Color(0xfff3effe)
//                                             : Colors.white,
//                                         borderRadius: BorderRadius.circular(12),
//                                         border: Border.all(
//                                             width: 1,
//                                             color: serve == "legal"
//                                                 ? Color(0xffa037fe)
//                                                 : AppColor.cE8E8E8)),
//                                     child: Center(
//                                       child: Text(
//                                         "Legal Entity",
//                                         style: TextFontStyle.urbanist10W400
//                                             .copyWith(
//                                                 fontSize: 14,
//                                                 color: AppColor.c757575),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               UIHelper.horizontalSpace(8.w),
//                             ],
//                           ),
//                           UIHelper.verticalSpace(16.h),
//                         ],
//                       ),
//                     ),
//                   ),
//                   UIHelper.verticalSpace(24.h),
//
//                   /// ===================== Legal Information ====================== ///
//
//                   Container(
//                     color: AppColor.cFFFFFF,
//                     width: double.infinity,
//                     child: Padding(
//                       padding:
//                           EdgeInsets.symmetric(horizontal: 24, vertical: 18),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             "Legal Information",
//                             style: TextFontStyle.urbanist10W600.copyWith(
//                                 fontSize: 16, color: AppColor.c000000),
//                           ),
//                           UIHelper.verticalSpace(18.h),
//                           SameText(
//                             txt: "Monthly Income",
//                           ),
//                           UIHelper.verticalSpace(10.h),
//                           SameContainer(
//                             text: "12000",
//                           ),
//                           UIHelper.verticalSpace(16.h),
//                           SameText(
//                             txt: "Annual Income of the company",
//                           ),
//                           UIHelper.verticalSpace(10.h),
//                           SameContainer(
//                             text: "999.99.9999",
//                           ),
//                           UIHelper.verticalSpace(16.h),
//                           SameText(
//                             txt: "Company Telephone Number",
//                           ),
//                           UIHelper.verticalSpace(10.h),
//                           SameContainer(
//                             text: "999.99.9999",
//                           ),
//                           UIHelper.verticalSpace(16.h),
//                           SameText(
//                             txt: "Business name of the company",
//                           ),
//                           UIHelper.verticalSpace(10.h),
//                           SameContainer(
//                             text: "999.99.9999",
//                           ),
//                           UIHelper.verticalSpace(16.h),
//                         ],
//                       ),
//                     ),
//                   ),
//                   UIHelper.verticalSpace(24.h),
//
//                   /// =============== Address Information ================== ///
//                   Container(
//                     color: AppColor.cFFFFFF,
//                     width: double.infinity,
//                     child: Padding(
//                       padding:
//                           EdgeInsets.symmetric(horizontal: 24, vertical: 18),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             "Address Information",
//                             style: TextFontStyle.urbanist10W600.copyWith(
//                                 fontSize: 16, color: AppColor.c000000),
//                           ),
//                           UIHelper.verticalSpace(18.h),
//                           SameText(
//                             txt: "Zipcode",
//                           ),
//                           UIHelper.verticalSpace(10.h),
//                           SameContainer(
//                             text: "1200",
//                           ),
//                           UIHelper.verticalSpace(16.h),
//                           SameText(
//                             txt: "Address",
//                           ),
//                           UIHelper.verticalSpace(10.h),
//                           SameContainer(
//                             text: "San fransisco",
//                           ),
//                           UIHelper.verticalSpace(16.h),
//                           Row(
//                             children: [
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     SameText(
//                                       txt: "House Number",
//                                     ),
//                                     UIHelper.verticalSpace(10.h),
//                                     SameContainer(
//                                       text: "24",
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               UIHelper.horizontalSpace(16.w),
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     SameText(
//                                       txt: "Road",
//                                     ),
//                                     UIHelper.verticalSpace(10.h),
//                                     SameContainer(
//                                       text: "45",
//                                     ),
//                                   ],
//                                 ),
//                               )
//                             ],
//                           ),
//                           UIHelper.verticalSpace(16.h),
//                           Row(
//                             children: [
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     SameText(
//                                       txt: "Neighborhood",
//                                     ),
//                                     UIHelper.verticalSpace(10.h),
//                                     SameContainer(
//                                       text: "Santos",
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               UIHelper.horizontalSpace(16.w),
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     SameText(
//                                       txt: "Complement",
//                                     ),
//                                     UIHelper.verticalSpace(10.h),
//                                     SameContainer(
//                                       text: "Ondolio",
//                                     ),
//                                   ],
//                                 ),
//                               )
//                             ],
//                           ),
//                           UIHelper.verticalSpace(16.h),
//                           Row(
//                             children: [
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     SameText(
//                                       txt: "City",
//                                     ),
//                                     UIHelper.verticalSpace(10.h),
//                                     SameContainer(
//                                       text: "Rio",
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               UIHelper.horizontalSpace(16.w),
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     SameText(
//                                       txt: "State",
//                                     ),
//                                     UIHelper.verticalSpace(10.h),
//                                     SameContainer(
//                                       text: "Rio de Janerio",
//                                     ),
//                                   ],
//                                 ),
//                               )
//                             ],
//                           )
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               );
//             }),
//       )),
//     );
//   }
// }
//
// class SameContainer extends StatelessWidget {
//   final dynamic text;
//   const SameContainer({super.key, required this.text});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       height: 44.h,
//       decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(4),
//           color: Colors.transparent,
//           border: Border.all(width: 1, color: Color(0xffe0e0e0))),
//       child: Center(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 12),
//           child: Row(
//             children: [
//               Text(
//                 text,
//                 style: TextFontStyle.urbanist10W400
//                     .copyWith(fontSize: 14, color: Color(0xff82808F)),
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
//   const SameText({super.key, required this.txt});
//
//   @override
//   Widget build(BuildContext context) {
//     return Text(
//       txt,
//       style: TextFontStyle.urbanist10W500
//           .copyWith(fontSize: 14, color: AppColor.c000000),
//     );
//   }
// }


// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:weslley_brito/assets_helper/app_colors.dart';
// import 'package:weslley_brito/assets_helper/app_image.dart';
// import 'package:weslley_brito/features/doctor/profile/model_data/doctor_profile_details_model_data/doctor_profile_details_model.dart';
// import 'package:weslley_brito/helpers/all_routes.dart';
// import 'package:weslley_brito/helpers/ui_helpers.dart';
// import 'package:weslley_brito/networks/api_acess.dart';
// import '../../../../assets_helper/app_fonts.dart';
// import '../../../../assets_helper/app_icons.dart';
// import '../../../../helpers/navigation_service.dart';
//
// class DoctorProfileDetailsScreen extends StatefulWidget {
//   const DoctorProfileDetailsScreen({super.key});
//
//   @override
//   State<DoctorProfileDetailsScreen> createState() =>
//       _DoctorProfileDetailsScreenState();
// }
//
// class _DoctorProfileDetailsScreenState
//     extends State<DoctorProfileDetailsScreen> {
//   var selectedGender = "male";
//   var serve = "individual";
//
//   @override
//   void initState() {
//     getDoctorProfileDetailsRxObj.doctorProfileScreenGetApi();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColor.cf7f7f7,
//       body: SafeArea(
//           child: SingleChildScrollView(
//             child: StreamBuilder<DoctorProfileDetailsModel>(
//                 stream: getDoctorProfileDetailsRxObj.dataFetcher,
//                 builder: (context, snapshot) {
//                   if (snapshot.connectionState == ConnectionState.waiting) {
//                     return const Center(child: CircularProgressIndicator());
//                   }
//
//                   if (snapshot.hasError) {
//                     return Center(child: Text('Error: ${snapshot.error}'));
//                   }
//
//                   if (!snapshot.hasData || snapshot.data?.data == null) {
//                     return const Center(child: Text('No profile data available.'));
//                   }
//
//                   var profileData = snapshot.data!.data;
//                   var accountInformation = profileData?.accountInformation;
//                   var addressInformation = profileData?.addressInformation;
//                   var financialInformation = profileData?.financialInformation;
//                   var legalInformation = profileData?.legalInformation;
//                   var medicalInformation = profileData?.medicalInformation;
//                   var personalInformation = profileData?.personalInformation;
//
//
//                   selectedGender = personalInformation?.gender ?? "male";
//                   serve = personalInformation?.accountType ?? "individual";
//
//                   return Column(
//                     children: [
//                       UIHelper.verticalSpace(17.h),
//
//                       /// ================ App bar ================== ///
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 24),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Row(
//                               children: [
//                                 GestureDetector(
//                                     onTap: () {
//                                       NavigationService.goBack;
//                                     },
//                                     child: SvgPicture.asset(
//                                       AppIcons.appBarArrow,
//                                       height: 24.h,
//                                       width: 24.w,
//                                     )),
//                                 UIHelper.horizontalSpace(12.w),
//                                 Text(
//                                   "Profile Details",
//                                   style: TextFontStyle.urbanist10W600.copyWith(
//                                     fontSize: 16,
//                                     color: AppColor.c000000,
//                                   ),
//                                 )
//                               ],
//                             ),
//                             GestureDetector(
//                                 onTap: () {
//                                   NavigationService.navigateToWithArgs(
//                                       Routes.doctorEditProfileScreen,{
//
//                                     // Profile Photo
//                                     'profilePicture': accountInformation?.profilePicture ?? 'profilePicture',
//
//
//                                     // Account Information
//                                     'userName':accountInformation?.userName?? 'userName',
//                                     'email': accountInformation?.email ?? 'email',
//                                     'phoneNumber': accountInformation?.phoneNumber ?? 'phoneNumber',
//
//                                     //Personal Information
//
//                                     'dateOfBirth': personalInformation?.dateOfBirth ?? "dateOfBirth",
//                                     'cpf': personalInformation?.cpf ?? 'cpf',
//                                     'gender': personalInformation?.gender ?? selectedGender ?? 'gender',
//                                     'serveAs': personalInformation?.accountType ?? serve ?? 'accountType',
//
//                                     // Legal Information
//                                     'monthlyIncome': legalInformation?.monthlyIncome ?? 'monthlyIncome',
//                                     'annualIncomeCompany': legalInformation?.annualIncomeCompany ?? 'annualIncomeCompany',
//                                     'companyPhone': legalInformation?.companyPhone ?? 'companyPhone',
//                                     'companyName': legalInformation?.companyName ?? 'companyName',
//
//                                     //Address Information
//                                     'zipcode': addressInformation?.complement ?? 'zipcode',
//                                     'street': addressInformation?.street ?? 'street',
//                                     'number': addressInformation?.number ?? 'number',
//                                     'neighborhood': addressInformation?.neighborhood ?? 'neighborhood',
//                                     'complement': addressInformation?.complement ?? 'complement',
//                                     'city': addressInformation?.city ?? 'city',
//                                     'state': addressInformation?.state ?? 'state',
//
//
//
//
//
//
//                                   });
//                                 },
//                                 child: Image.asset(
//                                   AppImages.penEdit,
//                                   height: 18.h,
//                                   width: 18.w,
//                                 ))
//                           ],
//                         ),
//                       ),
//                       UIHelper.verticalSpace(50.h),
//
//                       /// ================== profile photo =================== ///
//                       ClipRRect(
//                         borderRadius: BorderRadius.circular(12),
//                         child: accountInformation?.profilePicture != null
//                             ? Image.network(
//                           accountInformation!.profilePicture!,
//                           height: 100.h,
//                           width: 100.w,
//                           fit: BoxFit.cover,
//                           errorBuilder: (context, error, stackTrace) =>
//                               Image.asset(
//                                 AppImages.defaultPng,
//                                 height: 100.h,
//                                 width: 100.w,
//                               ),
//                         )
//                             : Image.asset(
//                           AppImages.defaultPng,
//                           height: 100.h,
//                           width: 100.w,
//                         ),
//                       ),
//                       UIHelper.verticalSpace(65.h),
//
//                       /// ===================== Account Information ====================== ///
//                       Container(
//                         color: AppColor.cFFFFFF,
//                         width: double.infinity,
//                         child: Padding(
//                           padding:
//                           EdgeInsets.symmetric(horizontal: 24, vertical: 18),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 "Account Information",
//                                 style: TextFontStyle.urbanist10W600.copyWith(
//                                     fontSize: 16, color: AppColor.c000000),
//                               ),
//                               UIHelper.verticalSpace(18.h),
//                               SameText(
//                                 txt: "Full Name",
//                               ),
//                               UIHelper.verticalSpace(10.h),
//                               SameContainer(
//                                 text: accountInformation?.userName ?? "N/A",
//                               ),
//                               UIHelper.verticalSpace(16.h),
//                               SameText(
//                                 txt: "Email",
//                               ),
//                               UIHelper.verticalSpace(10.h),
//                               SameContainer(
//                                 text: accountInformation?.email ?? "N/A",
//                               ),
//                               UIHelper.verticalSpace(16.h),
//                               SameText(
//                                 txt: "Phone Number",
//                               ),
//                               UIHelper.verticalSpace(10.h),
//                               SameContainer(
//                                 text: accountInformation?.phoneNumber ?? "N/A",
//                               ),
//                               UIHelper.verticalSpace(16.h),
//                             ],
//                           ),
//                         ),
//                       ),
//                       UIHelper.verticalSpace(24.h),
//
//                       /// ===================== Personal Information ====================== ///
//                       Container(
//                         color: AppColor.cFFFFFF,
//                         width: double.infinity,
//                         child: Padding(
//                           padding:
//                           EdgeInsets.symmetric(horizontal: 24, vertical: 18),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 "Personal Information",
//                                 style: TextFontStyle.urbanist10W600.copyWith(
//                                     fontSize: 16, color: AppColor.c000000),
//                               ),
//                               UIHelper.verticalSpace(18.h),
//                               SameText(
//                                 txt: "Date of Birth",
//                               ),
//                               UIHelper.verticalSpace(10.h),
//                               SameContainer(
//                                 text: personalInformation?.dateOfBirth != null
//                                     ? "${personalInformation!.dateOfBirth!.day}-${personalInformation.dateOfBirth!.month}-${personalInformation.dateOfBirth!.year}"
//                                     : "N/A",
//                               ),
//                               UIHelper.verticalSpace(16.h),
//                               SameText(
//                                 txt: "Codastro de Pessoas Fisicas (CPF)",
//                               ),
//                               UIHelper.verticalSpace(10.h),
//                               SameContainer(
//                                 text: personalInformation?.cpf ?? "N/A",
//                               ),
//                               UIHelper.verticalSpace(16.h),
//                               Text(
//                                 "Gender",
//                                 style: TextFontStyle.urbanist10W500.copyWith(
//                                     fontSize: 16, color: AppColor.c071431),
//                               ),
//                               UIHelper.verticalSpace(8.h),
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     child: GestureDetector(
//                                       onTap: () {
//                                         setState(() {
//                                           selectedGender = "male";
//                                         });
//                                       },
//                                       child: Container(
//                                         height: 46.h,
//                                         width: double.infinity,
//                                         decoration: BoxDecoration(
//                                             color: selectedGender == "male"
//                                                 ? Color(0xfff3effe)
//                                                 : Colors.white,
//                                             borderRadius: BorderRadius.circular(12),
//                                             border: Border.all(
//                                                 width: 1,
//                                                 color: selectedGender == "male"
//                                                     ? Color(0xffa037fe)
//                                                     : AppColor.cE8E8E8)),
//                                         child: Center(
//                                           child: Text(
//                                             "Male",
//                                             style: TextFontStyle.urbanist10W400
//                                                 .copyWith(
//                                                 fontSize: 14,
//                                                 color: AppColor.c757575),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   UIHelper.horizontalSpace(8.w),
//                                   Expanded(
//                                     child: GestureDetector(
//                                       onTap: () {
//                                         setState(() {
//                                           selectedGender = "female";
//                                         });
//                                       },
//                                       child: Container(
//                                         height: 46.h,
//                                         width: double.infinity,
//                                         decoration: BoxDecoration(
//                                             color: selectedGender == "female"
//                                                 ? Color(0xfff3effe)
//                                                 : Colors.white,
//                                             borderRadius: BorderRadius.circular(12),
//                                             border: Border.all(
//                                                 width: 1,
//                                                 color: selectedGender == "female"
//                                                     ? Color(0xffa037fe)
//                                                     : AppColor.cE8E8E8)),
//                                         child: Center(
//                                           child: Text(
//                                             "Female",
//                                             style: TextFontStyle.urbanist10W400
//                                                 .copyWith(
//                                                 fontSize: 14,
//                                                 color: AppColor.c757575),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   UIHelper.horizontalSpace(8.w),
//                                   Expanded(
//                                     child: GestureDetector(
//                                       onTap: () {
//                                         setState(() {
//                                           selectedGender = "other";
//                                         });
//                                       },
//                                       child: Container(
//                                         height: 46.h,
//                                         width: double.infinity,
//                                         decoration: BoxDecoration(
//                                             color: selectedGender == "other"
//                                                 ? Color(0xfff3effe)
//                                                 : Colors.white,
//                                             borderRadius: BorderRadius.circular(12),
//                                             border: Border.all(
//                                                 width: 1,
//                                                 color: selectedGender == "other"
//                                                     ? Color(0xffa037fe)
//                                                     : AppColor.cE8E8E8)),
//                                         child: Center(
//                                           child: Text(
//                                             "Other",
//                                             style: TextFontStyle.urbanist10W400
//                                                 .copyWith(
//                                                 fontSize: 14,
//                                                 color: AppColor.c757575),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   UIHelper.horizontalSpace(8.w),
//                                 ],
//                               ),
//                               UIHelper.verticalSpace(16.h),
//                               Text(
//                                 "I’ll serve as?",
//                                 style: TextFontStyle.urbanist10W500.copyWith(
//                                     fontSize: 16, color: AppColor.c071431),
//                               ),
//                               UIHelper.verticalSpace(8.h),
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     child: GestureDetector(
//                                       onTap: () {
//                                         setState(() {
//                                           serve = "individual";
//                                         });
//                                       },
//                                       child: Container(
//                                         height: 46.h,
//                                         width: double.infinity,
//                                         decoration: BoxDecoration(
//                                             color: serve == "individual"
//                                                 ? Color(0xfff3effe)
//                                                 : Colors.white,
//                                             borderRadius: BorderRadius.circular(12),
//                                             border: Border.all(
//                                                 width: 1,
//                                                 color: serve == "individual"
//                                                     ? Color(0xffa037fe)
//                                                     : AppColor.cE8E8E8)),
//                                         child: Center(
//                                           child: Text(
//                                             "Individual",
//                                             style: TextFontStyle.urbanist10W400
//                                                 .copyWith(
//                                                 fontSize: 14,
//                                                 color: AppColor.c757575),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   UIHelper.horizontalSpace(8.w),
//                                   Expanded(
//                                     child: GestureDetector(
//                                       onTap: () {
//                                         setState(() {
//                                           serve = "legal";
//                                         });
//                                       },
//                                       child: Container(
//                                         height: 46.h,
//                                         width: double.infinity,
//                                         decoration: BoxDecoration(
//                                             color: serve == "legal"
//                                                 ? Color(0xfff3effe)
//                                                 : Colors.white,
//                                             borderRadius: BorderRadius.circular(12),
//                                             border: Border.all(
//                                                 width: 1,
//                                                 color: serve == "legal"
//                                                     ? Color(0xffa037fe)
//                                                     : AppColor.cE8E8E8)),
//                                         child: Center(
//                                           child: Text(
//                                             "Legal Entity",
//                                             style: TextFontStyle.urbanist10W400
//                                                 .copyWith(
//                                                 fontSize: 14,
//                                                 color: AppColor.c757575),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   UIHelper.horizontalSpace(8.w),
//                                 ],
//                               ),
//                               UIHelper.verticalSpace(16.h),
//                             ],
//                           ),
//                         ),
//                       ),
//                       UIHelper.verticalSpace(24.h),
//
//                       /// ===================== Legal Information ====================== ///
//                       Container(
//                         color: AppColor.cFFFFFF,
//                         width: double.infinity,
//                         child: Padding(
//                           padding:
//                           EdgeInsets.symmetric(horizontal: 24, vertical: 18),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 "Legal Information",
//                                 style: TextFontStyle.urbanist10W600.copyWith(
//                                     fontSize: 16, color: AppColor.c000000),
//                               ),
//                               UIHelper.verticalSpace(18.h),
//                               SameText(
//                                 txt: "Monthly Income",
//                               ),
//                               UIHelper.verticalSpace(10.h),
//                               SameContainer(
//                                 text: legalInformation?.monthlyIncome ?? "N/A",
//                               ),
//                               UIHelper.verticalSpace(16.h),
//                               SameText(
//                                 txt: "Annual Income of the company",
//                               ),
//                               UIHelper.verticalSpace(10.h),
//                               SameContainer(
//                                 text: legalInformation?.annualIncomeCompany ?? "N/A",
//                               ),
//                               UIHelper.verticalSpace(16.h),
//                               SameText(
//                                 txt: "Company Telephone Number",
//                               ),
//                               UIHelper.verticalSpace(10.h),
//                               SameContainer(
//                                 text: legalInformation?.companyPhone ?? "N/A",
//                               ),
//                               UIHelper.verticalSpace(16.h),
//                               SameText(
//                                 txt: "Business name of the company",
//                               ),
//                               UIHelper.verticalSpace(10.h),
//                               SameContainer(
//                                 text: legalInformation?.companyName ?? "N/A",
//                               ),
//                               UIHelper.verticalSpace(16.h),
//                             ],
//                           ),
//                         ),
//                       ),
//                       UIHelper.verticalSpace(24.h),
//
//                       /// =============== Address Information ================== ///
//                       Container(
//                         color: AppColor.cFFFFFF,
//                         width: double.infinity,
//                         child: Padding(
//                           padding:
//                           EdgeInsets.symmetric(horizontal: 24, vertical: 18),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 "Address Information",
//                                 style: TextFontStyle.urbanist10W600.copyWith(
//                                     fontSize: 16, color: AppColor.c000000),
//                               ),
//                               UIHelper.verticalSpace(18.h),
//                               SameText(
//                                 txt: "Zipcode",
//                               ),
//                               UIHelper.verticalSpace(10.h),
//                               SameContainer(
//                                 text: addressInformation?.zipcode ?? "N/A",
//                               ),
//                               UIHelper.verticalSpace(16.h),
//                               SameText(
//                                 txt: "Address",
//                               ),
//                               UIHelper.verticalSpace(10.h),
//                               SameContainer(
//                                 text: addressInformation?.street ?? "N/A",
//                               ),
//                               UIHelper.verticalSpace(16.h),
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         SameText(
//                                           txt: "House Number",
//                                         ),
//                                         UIHelper.verticalSpace(10.h),
//                                         SameContainer(
//                                           text: addressInformation?.number ?? "N/A",
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   UIHelper.horizontalSpace(16.w),
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         SameText(
//                                           txt: "Road",
//                                         ),
//                                         UIHelper.verticalSpace(10.h),
//                                         SameContainer(
//                                           text: addressInformation?.street ?? "N/A",
//                                         ),
//                                       ],
//                                     ),
//                                   )
//                                 ],
//                               ),
//                               UIHelper.verticalSpace(16.h),
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         SameText(
//                                           txt: "Neighborhood",
//                                         ),
//                                         UIHelper.verticalSpace(10.h),
//                                         SameContainer(
//                                           text: addressInformation?.neighborhood ?? "N/A",
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   UIHelper.horizontalSpace(16.w),
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         SameText(
//                                           txt: "Complement",
//                                         ),
//                                         UIHelper.verticalSpace(10.h),
//                                         SameContainer(
//                                           text: addressInformation?.complement ?? "N/A",
//                                         ),
//                                       ],
//                                     ),
//                                   )
//                                 ],
//                               ),
//                               UIHelper.verticalSpace(16.h),
//                               Row(
//                                 children: [
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         SameText(
//                                           txt: "City",
//                                         ),
//                                         UIHelper.verticalSpace(10.h),
//                                         SameContainer(
//                                           text: addressInformation?.city ?? "N/A",
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   UIHelper.horizontalSpace(16.w),
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         SameText(
//                                           txt: "State",
//                                         ),
//                                         UIHelper.verticalSpace(10.h),
//                                         SameContainer(
//                                           text: addressInformation?.state ?? "N/A",
//                                         ),
//                                       ],
//                                     ),
//                                   )
//                                 ],
//                               )
//                             ],
//                           ),
//                         ),
//                       ),
//                     ],
//                   );
//                 }),
//           )),
//     );
//   }
// }
//
// class SameContainer extends StatelessWidget {
//   final String text; // Changed from dynamic to String to avoid type issues
//   const SameContainer({super.key, required this.text});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       height: 44.h,
//       decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(4),
//           color: Colors.transparent,
//           border: Border.all(width: 1, color: Color(0xffe0e0e0))),
//       child: Center(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 12),
//           child: Row(
//             children: [
//               Text(
//                 text,
//                 style: TextFontStyle.urbanist10W400
//                     .copyWith(fontSize: 14, color: Color(0xff82808F)),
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
//   const SameText({super.key, required this.txt});
//
//   @override
//   Widget build(BuildContext context) {
//     return Text(
//       txt,
//       style: TextFontStyle.urbanist10W500
//           .copyWith(fontSize: 14, color: AppColor.c000000),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import 'package:weslley_brito/features/doctor/profile/model_data/doctor_profile_details_model_data/doctor_profile_details_model.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import 'package:weslley_brito/networks/api_acess.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_icons.dart';
import '../../../../helpers/navigation_service.dart';

class DoctorProfileDetailsScreen extends StatefulWidget {
  const DoctorProfileDetailsScreen({super.key});

  @override
  State<DoctorProfileDetailsScreen> createState() =>
      _DoctorProfileDetailsScreenState();
}

class _DoctorProfileDetailsScreenState
    extends State<DoctorProfileDetailsScreen> {
  String? selectedGender; // Nullable করা হয়েছে
  String? serve; // Nullable করা হয়েছে

  @override
  void initState() {
    getDoctorProfileDetailsRxObj.doctorProfileScreenGetApi();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: SafeArea(
          child: StreamBuilder<DoctorProfileDetailsModel>(
              stream: getDoctorProfileDetailsRxObj.dataFetcher,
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

                var profileData = snapshot.data!.data;
                var accountInformation = profileData?.accountInformation;
                var addressInformation = profileData?.addressInformation;
                var financialInformation = profileData?.financialInformation;
                var legalInformation = profileData?.legalInformation;
                var medicalInformation = profileData?.medicalInformation;
                var personalInformation = profileData?.personalInformation;

                selectedGender = personalInformation?.gender ?? "male";
                serve = personalInformation?.accountType ?? "individual";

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
                          // DoctorProfileDetailsScreen-এর GestureDetector-এর onTap
                          GestureDetector(
                            onTap: () {
                              NavigationService.navigateToWithArgs(
                                Routes.doctorEditProfileScreen,
                                {
                                  // Profile Photo
                                  'profilePicture': accountInformation?.profilePicture?.toString() ?? 'N/A',

                                  // Account Information
                                  'userName': accountInformation?.userName?.toString() ?? 'N/A',
                                  'email': accountInformation?.email?.toString() ?? 'N/A',
                                  'phoneNumber': accountInformation?.phoneNumber?.toString() ?? 'N/A',

                                  // Personal Information
                                  'dateOfBirth': personalInformation?.dateOfBirth != null
                                      ? "${personalInformation!.dateOfBirth.toString().split(' ')[0]}"
                                      : 'N/A',
                                  'cpf': personalInformation?.cpf?.toString() ?? 'N/A',
                                  'gender': personalInformation?.gender?.toString() ?? selectedGender ?? 'male',
                                  'serveAs': personalInformation?.accountType?.toString() ?? serve ?? 'individual',

                                  // Legal Information
                                  'monthlyIncome': legalInformation?.monthlyIncome?.toString() ?? 'N/A',
                                  'annualIncomeCompany': legalInformation?.annualIncomeCompany?.toString() ?? 'N/A',
                                  'companyPhone': legalInformation?.companyPhone?.toString() ?? 'N/A',
                                  'companyName': legalInformation?.companyName?.toString() ?? 'N/A',

                                  // Address Information
                                  'zipcode': addressInformation?.zipcode?.toString() ?? 'N/A',
                                  'street': addressInformation?.street?.toString() ?? 'N/A',
                                  'number': addressInformation?.number?.toString() ?? 'N/A',
                                  'neighborhood': addressInformation?.neighborhood?.toString() ?? 'N/A',
                                  'complement': addressInformation?.complement?.toString() ?? 'N/A',
                                  'city': addressInformation?.city?.toString() ?? 'N/A',
                                  'state': addressInformation?.state?.toString() ?? 'N/A',
                                },
                              );
                            },
                            child: Image.asset(
                              AppImages.penEdit,
                              height: 18.h,
                              width: 18.w,
                            ),
                          )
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
                              child: accountInformation?.profilePicture != null
                                  ? Image.network(
                                accountInformation!.profilePicture!,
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
                                      text: accountInformation?.userName ?? "N/A",
                                    ),
                                    UIHelper.verticalSpace(16.h),
                                    SameText(
                                      txt: "Email",
                                    ),
                                    UIHelper.verticalSpace(10.h),
                                    SameContainer(
                                      text: accountInformation?.email ?? "N/A",
                                    ),
                                    UIHelper.verticalSpace(16.h),
                                    SameText(
                                      txt: "Phone Number",
                                    ),
                                    UIHelper.verticalSpace(10.h),
                                    SameContainer(
                                      text: accountInformation?.phoneNumber ?? "N/A",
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
                                    SameContainer(
                                      text: personalInformation?.dateOfBirth != null
                                          ? personalInformation!.dateOfBirth.toString().split(' ')[0]
                                          : "N/A",
                                    ),
                                    UIHelper.verticalSpace(16.h),
                                    SameText(txt: "Codastro de Pessoas Fisicas (CPF)"),
                                    UIHelper.verticalSpace(10.h),
                                    SameContainer(
                                      text: personalInformation?.cpf ?? "N/A",
                                    ),
                                    UIHelper.verticalSpace(16.h),
                                    Text(
                                      "Gender",
                                      style: TextFontStyle.urbanist10W500.copyWith(
                                        fontSize: 16.sp,
                                        color: AppColor.c071431,
                                      ),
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
                                                    ? const Color(0xfff3effe)
                                                    : Colors.white,
                                                borderRadius: BorderRadius.circular(12),
                                                border: Border.all(
                                                  width: 1,
                                                  color: selectedGender == "male"
                                                      ? const Color(0xffa037fe)
                                                      : AppColor.cE8E8E8,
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
                                                color: selectedGender == "female"
                                                    ? const Color(0xfff3effe)
                                                    : Colors.white,
                                                borderRadius: BorderRadius.circular(12),
                                                border: Border.all(
                                                  width: 1,
                                                  color: selectedGender == "female"
                                                      ? const Color(0xffa037fe)
                                                      : AppColor.cE8E8E8,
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
                                                color: selectedGender == "other"
                                                    ? const Color(0xfff3effe)
                                                    : Colors.white,
                                                borderRadius: BorderRadius.circular(12),
                                                border: Border.all(
                                                  width: 1,
                                                  color: selectedGender == "other"
                                                      ? const Color(0xffa037fe)
                                                      : AppColor.cE8E8E8,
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
                                        UIHelper.horizontalSpace(8.w),
                                      ],
                                    ),
                                    UIHelper.verticalSpace(16.h),
                                    Text(
                                      "I’ll serve as?",
                                      style: TextFontStyle.urbanist10W500.copyWith(
                                        fontSize: 16.sp,
                                        color: AppColor.c071431,
                                      ),
                                    ),
                                    UIHelper.verticalSpace(8.h),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                serve = "individual";
                                              });
                                            },
                                            child: Container(
                                              height: 46.h,
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                color: serve == "individual"
                                                    ? const Color(0xfff3effe)
                                                    : Colors.white,
                                                borderRadius: BorderRadius.circular(12),
                                                border: Border.all(
                                                  width: 1,
                                                  color: serve == "individual"
                                                      ? const Color(0xffa037fe)
                                                      : AppColor.cE8E8E8,
                                                ),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Individual",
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
                                                serve = "legal";
                                              });
                                            },
                                            child: Container(
                                              height: 46.h,
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                color: serve == "legal"
                                                    ? const Color(0xfff3effe)
                                                    : Colors.white,
                                                borderRadius: BorderRadius.circular(12),
                                                border: Border.all(
                                                  width: 1,
                                                  color: serve == "legal"
                                                      ? const Color(0xffa037fe)
                                                      : AppColor.cE8E8E8,
                                                ),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  "Legal Entity",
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
                                      ],
                                    ),
                                    UIHelper.verticalSpace(16.h),
                                  ],
                                ),
                              ),
                            ),
                            UIHelper.verticalSpace(24.h),

                            /// ===================== Legal Information ====================== ///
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
                                      "Legal Information",
                                      style: TextFontStyle.urbanist10W600.copyWith(
                                          fontSize: 16.sp, color: AppColor.c000000),
                                    ),
                                    UIHelper.verticalSpace(18.h),
                                    SameText(
                                      txt: "Monthly Income",
                                    ),
                                    UIHelper.verticalSpace(10.h),
                                    SameContainer(
                                      text: legalInformation?.monthlyIncome ?? "N/A",
                                    ),
                                    UIHelper.verticalSpace(16.h),
                                    SameText(
                                      txt: "Annual Income of the company",
                                    ),
                                    UIHelper.verticalSpace(10.h),
                                    SameContainer(
                                      text: legalInformation?.annualIncomeCompany ??
                                          "N/A",
                                    ),
                                    UIHelper.verticalSpace(16.h),
                                    SameText(
                                      txt: "Company Telephone Number",
                                    ),
                                    UIHelper.verticalSpace(10.h),
                                    SameContainer(
                                      text: legalInformation?.companyPhone ?? "N/A",
                                    ),
                                    UIHelper.verticalSpace(16.h),
                                    SameText(
                                      txt: "Business name of the company",
                                    ),
                                    UIHelper.verticalSpace(10.h),
                                    SameContainer(
                                      text: legalInformation?.companyName ?? "N/A",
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
                                      text: addressInformation?.zipcode ?? "N/A",
                                    ),
                                    UIHelper.verticalSpace(16.h),
                                    SameText(
                                      txt: "Address",
                                    ),
                                    UIHelper.verticalSpace(10.h),
                                    SameContainer(
                                      text: addressInformation?.street ?? "N/A",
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
                                              SameContainer(
                                                text: addressInformation?.number ?? "N/A",
                                              ),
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
                                              SameContainer(
                                                text: addressInformation?.street ?? "N/A",
                                              ),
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
                                              SameContainer(
                                                text: addressInformation?.neighborhood ??
                                                    "N/A",
                                              ),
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
                                              SameContainer(
                                                text: addressInformation?.complement ??
                                                    "N/A",
                                              ),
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
                                              SameContainer(
                                                text: addressInformation?.city ?? "N/A",
                                              ),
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
                                              SameContainer(
                                                text: addressInformation?.state ?? "N/A",
                                              ),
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
                    ),
                  ],
                );
              })),
    );
  }
}

class SameContainer extends StatelessWidget {
  final String text;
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