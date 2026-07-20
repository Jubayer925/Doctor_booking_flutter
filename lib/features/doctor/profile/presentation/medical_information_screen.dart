import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/features/doctor/profile/model_data/get_medical_info.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import 'package:weslley_brito/networks/api_acess.dart';

import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_icons.dart';
import '../../../../assets_helper/app_image.dart';
import '../../../../common_widgets/custom_textfeild.dart';
import '../../../../common_widgets/loading_dialogue.dart';
import '../../../../common_widgets/video_player.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../client/profile/presentation/edit_profile_screen.dart';

class MedicalInformationScreen extends StatefulWidget {
  const MedicalInformationScreen({super.key});

  @override
  State<MedicalInformationScreen> createState() =>
      _MedicalInformationScreenState();
}

class _MedicalInformationScreenState extends State<MedicalInformationScreen> {
  @override
  void initState() {
    // TODO: implement initState
    getMedicalInfoRxObj.getMedicalInfo();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: SafeArea(
          child: SingleChildScrollView(
        child: StreamBuilder<MedicalInfoModel>(
          stream: getMedicalInfoRxObj.dataFetcher,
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
              return const Center(child: Text("No Data. found"));
            } else {
              final value = snapshot.data?.data?.medicalInformation;
              return Column(
                children: [
                  UIHelper.verticalSpace(17.h),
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
                              "Medical Information",
                              style: TextFontStyle.urbanist10W600.copyWith(
                                fontSize: 16,
                                color: AppColor.c000000,
                              ),
                            )
                          ],
                        ),
                        GestureDetector(
                            onTap: () {
                              NavigationService.navigateTo(
                                  Routes.mediInfoEditScreen);
                            },
                            child: Image.asset(
                              AppImages.penEdit,
                              height: 18.h,
                              width: 18.w,
                            ))
                      ],
                    ),
                  ),
                  UIHelper.verticalSpace(36.h),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      "If you change any information here, your account will return to pending and awaiting verification",
                      style: TextFontStyle.urbanist10W400.copyWith(
                        fontSize: 14,
                        color: AppColor.c000000,
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(18.h),

                  /// ========================= Medical Record Number ===================== ///
                  Container(
                    width: double.infinity,
                    color: AppColor.cFFFFFF,
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Medical Record Number",
                            style: TextFontStyle.urbanist10W600.copyWith(
                              fontSize: 14,
                              color: AppColor.c000000,
                            ),
                          ),
                          UIHelper.verticalSpace(8.h),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SameText(
                                      txt: "CRM",
                                    ),
                                    UIHelper.verticalSpace(8.h),
                                    CustomTextField(
                                      controller: TextEditingController(),
                                      read: true,
                                      hintText: value?.crm.toString(),
                                      fieldColor: Colors.transparent,
                                      rightIcon: value?.verificationStatus ==
                                              "approved"
                                          ? AppIcons.verifiedSvg
                                          : null,
                                      radius: 4.0,
                                      borderColor: Color(0xffebebeb),
                                      height: 45.h,
                                    ),
                                  ],
                                ),
                              ),
                              UIHelper.horizontalSpace(11.w),
                              SizedBox(
                                width: 79.w,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SameText(
                                      txt: "UF",
                                    ),
                                    UIHelper.verticalSpace(8.h),
                                    CustomTextField(
                                      controller: TextEditingController(),
                                      hintText: value?.uf.toString(),
                                      read: true,
                                      fieldColor: Colors.transparent,
                                      rightIcon: value?.verificationStatus ==
                                              "approved"
                                          ? AppIcons.verifiedSvg
                                          : null,
                                      radius: 4.0,
                                      borderColor: Color(0xffebebeb),
                                      height: 45.h,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(24.h),

                  /// ================================ Speciality ============= ///
                  Container(
                    width: double.infinity,
                    color: AppColor.cFFFFFF,
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Speciality",
                            style: TextFontStyle.urbanist10W600.copyWith(
                              fontSize: 14,
                              color: AppColor.c000000,
                            ),
                          ),
                          UIHelper.verticalSpace(8.h),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomTextField(
                                      controller: TextEditingController(),
                                      hintText:
                                          value?.specializations?.join(", "),
                                      fieldColor: Colors.transparent,
                                      read: true,
                                      rightIcon: value?.verificationStatus ==
                                              "approved"
                                          ? AppIcons.verifiedSvg
                                          : null,
                                      radius: 4.0,
                                      borderColor: Color(0xffebebeb),
                                      height: 45.h,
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

                  /// ========================= Speciality ================= ///

                  Container(
                    width: double.infinity,
                    color: AppColor.cFFFFFF,
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Presentation Video",
                            style: TextFontStyle.urbanist10W600.copyWith(
                              fontSize: 14,
                              color: AppColor.c000000,
                            ),
                          ),
                          UIHelper.verticalSpace(8.h),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => VideoPlayerScreen(
                                    url: value?.presentationVideo.toString() ??
                                        "",
                                  ),
                                ),
                              );
                            },
                            child: Container(
                              width: double.infinity,
                              height: 87.h,
                              decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  border: Border.all(
                                      width: 1, color: Color(0xffcccccc))),
                              child: Padding(
                                padding: EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    Image.asset(
                                      AppImages.videoIcon,
                                      height: double.infinity,
                                      width: 61.h,
                                    ),
                                    UIHelper.horizontalSpace(12.w),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "My Doutor Facil Presentation Video",
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextFontStyle.urbanist10W600
                                              .copyWith(
                                            fontSize: 12,
                                            color: AppColor.c000000,
                                          ),
                                        ),
                                        Text(
                                          "3.00",
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextFontStyle.urbanist10W400
                                              .copyWith(
                                            fontSize: 12,
                                            color: AppColor.c000000,
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(24.h),
                ],
              );
            }
          },
        ),
      )),
    );
  }
}
