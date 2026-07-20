import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_fonts.dart';
import 'package:weslley_brito/assets_helper/app_icons.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import 'package:weslley_brito/features/doctor/profile/model_data/doctor_profile_details_model_data/doctor_profile_details_model.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';

import '../../../../networks/api_acess.dart';
import '../../../client/profile/widget/logout_box.dart';

class DoctorProfileScreen extends StatefulWidget {
  const DoctorProfileScreen({super.key});

  @override
  State<DoctorProfileScreen> createState() => _DoctorProfileScreenState();
}

class _DoctorProfileScreenState extends State<DoctorProfileScreen> {


  @override
  void initState() {
    // TODO: implement initState
    getDoctorProfileDetailsRxObj.doctorProfileScreenGetApi();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: Column(
        children: [
          /// ================== Appbar , avatar, name, email, phone ================ ///
          Stack(
            children: [
              Image.asset(
                AppImages.doctorProfileBg,
                height: 278.h,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Positioned(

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
                        return const Center(child: Text('No data available.'));
                      }
                      
                      final profile = snapshot.data?.data?.accountInformation;
                      
                      return Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              profile?.profilePicture?.toString() ?? "",
                              height: 100.h,
                              width: 100.w,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  height: 100.h,
                                  width: 100.w,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[300],
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Icon(
                                    Icons.person,
                                    size: 40,
                                    color: Colors.grey,
                                  ),
                                );
                              },
                            ),
                          ),

                          UIHelper.verticalSpace(20.h),
                          Text(
                            profile?.userName.toString() ?? "Guest",
                            style: TextFontStyle.urbanist10W500
                                .copyWith(fontSize: 24.sp, color: AppColor.c000000),
                          ),
                          UIHelper.verticalSpace(8.h),
                          Text(
                            profile?.email?.toString() ?? "",
                            style: TextFontStyle.urbanist10W400
                                .copyWith(fontSize: 14.sp, color: AppColor.c000000),
                          ),
                          UIHelper.verticalSpace(8.h),
                          Text(
                            profile?.phoneNumber?.toString() ?? "",
                            style: TextFontStyle.urbanist10W400
                                .copyWith(fontSize: 14.sp, color: AppColor.c000000),
                          )
                        ],
                      );
                    }),

                bottom: 20,
                right: 0,
                left: 0,
              )
            ],
          ),
          Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    UIHelper.verticalSpace(24.h),

                    /// ============= Personal Info, profile, family, payment details ============== ///
                    Container(
                      width: double.infinity,
                      color: AppColor.cFFFFFF,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Personal Information",
                              style: TextFontStyle.urbanist10W600
                                  .copyWith(fontSize: 16.sp, color: AppColor.c000000),
                            ),
                            UIHelper.verticalSpace(18.h),
                            ProfileItems(
                              title: "Profile details",
                              icon: AppIcons.profileProfile,
                              onclick: () {
                                NavigationService.navigateTo(Routes.doctorProfileDetailsScreen);
                              },
                            ),
                            Container(
                              height: 1,
                              width: double.infinity,
                              color: Color(0xffE0E0E0),
                            ),
                            ProfileItems(
                              title: "Medical information",
                              icon: AppIcons.profileFamily,
                              onclick: () {
                                NavigationService.navigateTo(Routes.medicalInformationScreen);
                              },
                            ),
                            Container(
                              height: 1,
                              width: double.infinity,
                              color: Color(0xffE0E0E0),
                            ),
                            ProfileItems(
                              title: "Financial info",
                              icon: AppIcons.profilePayment,
                              onclick: () {
                                NavigationService.navigateTo(Routes.financialInfoScreen);
                              },
                            ),
                          ],
                        ),
                      ),
                    ),

                    UIHelper.verticalSpace(24.h),

                    /// ================== Support, Contact, Faq, terms, privacy ================= ///
                    Container(
                      width: double.infinity,
                      color: AppColor.cFFFFFF,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Support",
                              style: TextFontStyle.urbanist10W600
                                  .copyWith(fontSize: 16.sp, color: AppColor.c000000),
                            ),
                            UIHelper.verticalSpace(18.h),
                            ProfileItems(
                              title: "Contact Us",
                              icon: AppIcons.profileContact,
                              onclick: () {
                                NavigationService.navigateTo(Routes.contactUsScreen);
                              },
                            ),
                            Container(
                              height: 1,
                              width: double.infinity,
                              color: Color(0xffE0E0E0),
                            ),
                            ProfileItems(
                              title: "FAQs",
                              icon: AppIcons.profileFaq,
                              onclick: () {
                                NavigationService.navigateTo(Routes.faqScreen);
                              },
                            ),
                            Container(
                              height: 1,
                              width: double.infinity,
                              color: Color(0xffE0E0E0),
                            ),
                            ProfileItems(
                              title: "Terms and Condition",
                              icon: AppIcons.profileTerm,
                              onclick: () {},
                            ),
                            Container(
                              height: 1,
                              width: double.infinity,
                              color: Color(0xffE0E0E0),
                            ),
                            ProfileItems(
                              title: "Privacy Policy",
                              icon: AppIcons.profilePrivacy,
                              onclick: () {},
                            ),
                            Container(
                              height: 1,
                              width: double.infinity,
                              color: Color(0xffE0E0E0),
                            ),
                            ProfileItems(
                              title: "Log Out",
                              icon: AppIcons.getOut,
                              titleColor: Colors.red,
                              onclick: () {
                                logoutDialogueBox(context, (value){});
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ))
        ],
      ),
    );
  }
}

class ProfileItems extends StatelessWidget {
  final String title;
  final VoidCallback onclick;
  final dynamic icon;
  final dynamic titleColor;
  const ProfileItems(
      {super.key,
        required this.icon,
        required this.title,
        this.titleColor,
        required this.onclick});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onclick,
      child: Container(
        color: Colors.transparent,
        height: 58.h,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                SvgPicture.asset(
                  icon,
                  height: 24.h,
                  width: 24.w,
                ),
                UIHelper.horizontalSpace(12.w),
                Text(
                  title,
                  style: TextFontStyle.urbanist10W400
                      .copyWith(fontSize: 16.sp, color: titleColor??  AppColor.c000000),
                ),
              ],
            ),
            Image.asset(
              AppImages.rightArrow,
              height: 24.h,
              width: 24.w,
            )
          ],
        ),
      ),
    );




  }
}
