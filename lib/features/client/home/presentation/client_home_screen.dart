import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_fonts.dart';
import 'package:weslley_brito/assets_helper/app_icons.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import 'package:weslley_brito/features/client/home/model/patients_home_model.dart';
import 'package:weslley_brito/features/client/home/widget/custom_progress_bar.dart';
import 'package:weslley_brito/features/client/home/widget/looking_for_widget.dart';
import 'package:weslley_brito/features/client/home/widget/start_constultations_widget.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import 'package:weslley_brito/networks/api_acess.dart';

import '../../../../common_widgets/loading_dialogue.dart';
import '../../notifications/model/client_notification_model.dart';

class ClientHomeScreen extends StatefulWidget {
  const ClientHomeScreen({super.key});

  @override
  State<ClientHomeScreen> createState() => _ClientHomeScreenState();
}

class _ClientHomeScreenState extends State<ClientHomeScreen> {
  @override
  void initState() {
    getPatientHomeApiRxObj.getPatientHome();
    getClientNotificationApiRxObj.getClientNotify();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),
      body: StreamBuilder<PatientsHomeModel>(
        stream: getPatientHomeApiRxObj.dataFetcher,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: LoadingDialog(
                loadText: "Loading....",
                bgColor: Colors.transparent,
              ),
            );
          } else if (snapshot.hasError) {
            return const Center(child: Text("Something went wrong!"));
          } else if (!snapshot.hasData || snapshot.data!.data == null) {
            return const Center(child: Text("No Data found"));
          }

          final data = snapshot.data!.data!;
          final complete = data.completeRegistration;
          final special = data.allSpecialists ?? [];
          final userImage = complete?.profilePhoto;
          final userName = complete?.patientName ?? "Guest";

          return Column(
            children: [
              /// ================= HEADER ================= ///
              Stack(
                children: [
                  Image.asset(
                    AppImages.appbarImage,
                    height: 270.h,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    top: 56,
                    left: 24,
                    right: 24,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.network(
                                    userImage ?? "",
                                    height: 48.h,
                                    width: 48.w,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Image.asset(
                                        AppImages.placeHolder,
                                        height: 48.h,
                                        width: 48.w,
                                        fit: BoxFit.cover,
                                      );
                                    },
                                  ),
                                ),
                                UIHelper.horizontalSpace(12.w),
                                GestureDetector(
                                  onTap: () {
                                    NavigationService.navigateTo(
                                        Routes.manageFamilyScreen);
                                  },
                                  child: Image.asset(
                                    AppImages.familiars,
                                    height: 43.h,
                                    width: 43.w,
                                  ),
                                ),
                              ],
                            ),
                            GestureDetector(
                                onTap: () {
                                  NavigationService.navigateTo(Routes.clientNotification);
                                },
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    SvgPicture.asset(
                                      AppIcons.notification,
                                      height: 36.h,
                                      width: 36.w,
                                    ),
                                    Positioned(
                                        top: 0,
                                        right: 0,
                                        child: StreamBuilder<ClientNotificationModel>(
                                            stream: getClientNotificationApiRxObj.dataFetcher,
                                            builder: (context, snapshot) {
                                              if (snapshot.connectionState == ConnectionState.waiting) {
                                                return const Center(child: CircularProgressIndicator());
                                              }

                                              if (snapshot.hasError) {
                                                return Center(child: Text('Error: ${snapshot.error}'));
                                              }

                                              if (!snapshot.hasData || snapshot.data?.data == null ||
                                                  snapshot.data!.data!.isEmpty) {
                                                return const Center(child: Text(''));
                                              }

                                              final value = snapshot.data?.data;

                                              return Container(
                                                height: 10.h,
                                                width: 10.w,
                                                decoration: BoxDecoration(
                                                  color: value?[0].readAt == null? Colors.red : Colors.transparent,
                                                  shape: BoxShape.circle,
                                                ),
                                              );
                                            })
                                    ),
                                  ],
                                )
                            )
                          ],
                        ),
                        UIHelper.verticalSpace(16.h),
                        Text(
                          "Welcome, $userName",
                          style: TextFontStyle.urbanist10W600.copyWith(
                            fontSize: 18.sp,
                            color: AppColor.cFFFFFF,
                          ),
                        ),
                        UIHelper.verticalSpace(8.h),
                        Text(
                          "What has come of your health today, Ready to start a new consultation?",
                          style: TextFontStyle.urbanist10W400.copyWith(
                            fontSize: 12.sp,
                            color: AppColor.cFFFFFF,
                          ),
                        ),
                        UIHelper.verticalSpace(10.h),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              child: Image.asset(
                                AppImages.startC,
                                height: 41.h,
                                width: 170.w,
                              ),
                              onTap: () {
                                NavigationService.navigateTo(
                                    Routes.consultationChoseScreen);
                              },
                            ),
                            GestureDetector(
                              onTap: () {
                                NavigationService.navigateTo(
                                    Routes.manageFamilyScreen);
                              },
                              child: Row(
                                children: [
                                  Text(
                                    "Manage profile",
                                    style: TextFontStyle.urbanist10W600.copyWith(
                                      fontSize: 12.sp,
                                      color: AppColor.cFFFFFF,
                                    ),
                                  ),
                                  UIHelper.horizontalSpace(6.w),
                                  SvgPicture.asset(
                                    AppIcons.manageProfile,
                                    height: 16,
                                    width: 16,
                                  ),
                                ],
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),

              /// ================= BODY CONTENT ================= ///
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      UIHelper.verticalSpace(20.h),
                      Row(
                        children: [
                          AvailablePeopleWidget(
                            img: AppImages.active,
                            number: data.activeDoctors.toString(),
                            title: "Active Doctors",
                          ),
                          UIHelper.horizontalSpace(12.w),
                          AvailablePeopleWidget(
                            img: AppImages.specialist,
                            number: data.specialistOnline.toString(),
                            title: "Specialists Online",
                          ),
                          UIHelper.horizontalSpace(12.w),
                          AvailablePeopleWidget(
                            img: AppImages.consultations,
                            number: data.yourConsultation.toString(),
                            title: "Consultations",
                          ),
                        ],
                      ),
                      UIHelper.verticalSpace(24.h),

                      StartConsultationsWidget(),
                      UIHelper.verticalSpace(24.h),


                      if (complete?.percentage != null && complete!.percentage! < 100)
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: AppColor.cFFFFFF,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "Complete Registration",
                                      style: TextFontStyle.urbanist10W500.copyWith(
                                        fontSize: 14.sp,
                                        color: AppColor.c071431,
                                      ),
                                    ),
                                    Text(
                                      "${complete.percentage?.toString() ?? ""} %",
                                      style: TextFontStyle.urbanist10W600.copyWith(
                                        fontSize: 14.sp,
                                        color: AppColor.c9735FE,
                                      ),
                                    ),
                                  ],
                                ),
                                UIHelper.verticalSpace(16.h),
                                Row(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.network(
                                        userImage ?? "",
                                        height: 40.h,
                                        width: 40.w,
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) {
                                          return Image.asset(
                                            AppImages.placeHolder,
                                            height: 40.h,
                                            width: 40.w,
                                            fit: BoxFit.cover,
                                          );
                                        },
                                      ),
                                    ),
                                    UIHelper.horizontalSpace(12.w),
                                    Expanded(
                                      child: CustomLinearProgressBar(
                                        percentage: complete.percentage!.toDouble(),
                                      ),
                                    ),
                                  ],
                                ),
                                UIHelper.verticalSpace(16.h),
                                Container(
                                  height: 1,
                                  width: double.infinity,
                                  color: const Color(0xffEBECEF),
                                ),
                                UIHelper.verticalSpace(16.h),
                                Text(
                                  "Next steps",
                                  style: TextFontStyle.urbanist10W600.copyWith(
                                    fontSize: 12.sp,
                                    color: AppColor.c071431,
                                  ),
                                ),
                                UIHelper.verticalSpace(8.h),
                                ListView.builder(
                                  padding: EdgeInsets.zero,
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: complete.nextStep?.length ?? 0,
                                  itemBuilder: (context, index) {
                                    final nextMessage = complete.nextStep?[index];
                                    return Row(
                                      children: [
                                        Image.asset(AppImages.cross, height: 10, width: 10),
                                        UIHelper.horizontalSpace(12.w),
                                        Text(
                                          nextMessage?.message ?? "",
                                          style: TextFontStyle.urbanist10W400.copyWith(
                                            fontSize: 10.sp,
                                            color: AppColor.c071431,
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                                UIHelper.verticalSpace(16.h),
                                Text(
                                  "Completed",
                                  style: TextFontStyle.urbanist10W600.copyWith(
                                    fontSize: 12.sp,
                                    color: AppColor.c071431,
                                  ),
                                ),
                                UIHelper.verticalSpace(8.h),
                                ListView.builder(
                                  padding: EdgeInsets.zero,
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: complete.complete?.length ?? 0,
                                  itemBuilder: (context, index) {
                                    final compMessage = complete.complete?[index];
                                    return Row(
                                      children: [
                                        Image.asset(AppImages.check, height: 10, width: 10),
                                        UIHelper.horizontalSpace(12.w),
                                        Text(
                                          compMessage?.message ?? "",
                                          style: TextFontStyle.urbanist10W400.copyWith(
                                            fontSize: 10.sp,
                                            color: const Color(0xff00BB1F),
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                                UIHelper.verticalSpace(16.h),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        NavigationService.navigateTo(Routes.profileDetailsScreen);
                                      },
                                      child: Text(
                                        "Complete Profile",
                                        style: TextFontStyle.urbanist10W600.copyWith(
                                          fontSize: 8.sp,
                                          color: AppColor.c9735FE,
                                        ),
                                      ),
                                    ),
                                    UIHelper.horizontalSpace(6.w),
                                    Image.asset(
                                      AppImages.arrowFill,
                                      height: 8.h,
                                      width: 8.w,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),

                      UIHelper.verticalSpace(24.h),

                      LookingForWidget(
                        title1: special.isNotEmpty ? special[0] : "",
                        title2: special.length > 1 ? special[1] : "",
                        title3: special.length > 2 ? special[2] : "",
                        title4: special.length > 3 ? special[3] : "",
                        title5: special.length > 4 ? special[4] : "",
                        title6: special.length > 5 ? special[5] : "",
                        data: snapshot.data!,
                      ),

                      UIHelper.verticalSpace(24.h),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  /// extracted for readability
  Widget _buildCompleteRegistrationCard(
      CompleteRegistration? complete, String? userImage) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColor.cFFFFFF,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // same content as your old complete profile widget...
          ],
        ),
      ),
    );
  }
}


class AvailablePeopleWidget extends StatelessWidget {
  final String title;
  final dynamic number;
  final String img;
  const AvailablePeopleWidget({
    super.key,
    required this.title,
    required this.img,
    required this.number
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(child: Container(
      width: double.infinity,
      color: AppColor.cFFFFFF,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(img, height: 32.h, width: 32.w, fit: BoxFit.cover,),
                UIHelper.verticalSpace(6.h),
                Text(number.toString(), style: TextFontStyle.urbanist10W600.copyWith(fontSize: 16.sp, color: AppColor.c9735FE,)),
                UIHelper.verticalSpace(2.h),
                Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextFontStyle.urbanist10W400.copyWith(fontSize: 12.sp, color: AppColor.c071431,)),

              ],
            ),
            Positioned(child: SvgPicture.asset(AppIcons.redirect, height: 12.h, width: 12.w, ), top: 8, right: 8,)
          ],
        )
      ),
    ));
  }
}
