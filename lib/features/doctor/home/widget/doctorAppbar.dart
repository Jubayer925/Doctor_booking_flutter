import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../assets_helper/app_colors.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_icons.dart';
import '../../../../assets_helper/app_image.dart';
import '../../../../common_widgets/loading_dialogue.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../../../networks/api_acess.dart';
import '../../notification/model/doctor_notification_model.dart';

class Doctorappbar extends StatefulWidget {
  final dynamic name;
  final dynamic avatar;
  final bool isOnline;

  const Doctorappbar({
    super.key,
    required this.name,
    required this.avatar,
    required this.isOnline,
  });

  @override
  State<Doctorappbar> createState() => _DoctorappbarState();
}

class _DoctorappbarState extends State<Doctorappbar> {
  bool isOnline = false;

  @override
  void initState() {
    super.initState();
    isOnline = widget.isOnline;
    getDoctorNotificationApiRxObj.getDoctorNotify();
  }

  @override
  void didUpdateWidget(covariant Doctorappbar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isOnline != widget.isOnline) {
      setState(() {
        isOnline = widget.isOnline;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          AppImages.doctorAppbarBg,
          height: 270.h,
          width: double.infinity,
          fit: BoxFit.cover,
        ),

        Positioned(
          top: 46,
          left: 24,
          right: 24,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// ---------------- TOP BAR ----------------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: Image.network(
                      widget.avatar.toString(),
                      height: 48.h,
                      width: 48.w,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 48.h,
                          width: 48.w,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade200,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Icon(
                            Icons.person,
                            size: 24.sp,
                            color: Colors.grey,
                          ),
                        );
                      },
                    ),
                  ),

                  /// NOTIFICATION ICON
                  GestureDetector(
                    onTap: () {
                      NavigationService.navigateTo(Routes.doctorNotification);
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
                          child: StreamBuilder<DoctorNotificationModel>(
                            stream: getDoctorNotificationApiRxObj.dataFetcher,
                            builder: (context, snapshot) {
                              if (!snapshot.hasData ||
                                  snapshot.data?.data == null ||
                                  snapshot.data!.data!.isEmpty) {
                                return const SizedBox();
                              }

                              final value = snapshot.data?.data;

                              return Container(
                                height: 10.h,
                                width: 10.w,
                                decoration: BoxDecoration(
                                  color: value?[0].readAt == null
                                      ? Colors.red
                                      : Colors.transparent,
                                  shape: BoxShape.circle,
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              UIHelper.verticalSpace(10.h),

              /// NAME
              Text(
                "${widget.name}",
                style: TextFontStyle.urbanist10W600.copyWith(
                  fontSize: 18.sp,
                  color: AppColor.cFFFFFF,
                ),
              ),

              UIHelper.verticalSpace(8.h),

              Text(
                "Let’s help you continue saving lives today. Ready to start\na new consultation?",
                style: TextFontStyle.urbanist10W400.copyWith(
                  fontSize: 12.sp,
                  color: AppColor.cFFFFFF,
                ),
              ),

              UIHelper.verticalSpace(10.h),

              /// ---------------- ONLINE / OFFLINE BUTTON ----------------
              isOnline == false
                  ? Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () async {
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (_) =>
                        const LoadingDialog(loadText: "Updating..."),
                      );

                      bool success = await doctorOnlineRxObj.toggleOnline(
                        is_online: true,
                      );

                      Navigator.pop(context);

                      if (success) {
                        setState(() {
                          isOnline = true;
                        });

                        /// 🔥 Refresh parent UI
                        getVerificationStatusApiRxObj
                            .getVerificationStatus();
                      }
                    },
                    child: Container(
                      height: 48.h,
                      decoration: BoxDecoration(
                        color: const Color(0xffA9A4AB),
                        border: Border.all(
                            width: 1, color: AppColor.cFFFFFF),
                        borderRadius: BorderRadius.circular(42),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 7),
                      child: Row(
                        children: [
                          Image.asset(
                            AppImages.slideButtonLeft,
                            height: 34.h,
                            width: 34.w,
                          ),
                          UIHelper.horizontalSpace(12.w),
                          Text(
                            "Start receiving patients",
                            style:
                            TextFontStyle.urbanist10W500.copyWith(
                              fontSize: 16.sp,
                              color: AppColor.cFFFFFF,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              )

              /// ---- ONLINE VIEW ----
                  : Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: () async {
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (_) =>
                        const LoadingDialog(loadText: "Going offline..."),
                      );

                      bool success = await doctorOnlineRxObj.toggleOnline(
                        is_online: false,
                      );

                      Navigator.pop(context);

                      if (success) {
                        setState(() {
                          isOnline = false;
                        });

                        /// 🔥 Refresh parent UI
                        getVerificationStatusApiRxObj
                            .getVerificationStatus();
                      }
                    },
                    child: Container(
                      height: 48.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                            width: 3, color: const Color(0xff8904FE)),
                        borderRadius: BorderRadius.circular(42),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 7),
                      child: Row(
                        children: [
                          Text(
                            "You’re Online",
                            style:
                            TextFontStyle.urbanist10W600.copyWith(
                              fontSize: 14.sp,
                              color: const Color(0xff712BFE),
                            ),
                          ),
                          UIHelper.horizontalSpace(97.w),
                          Image.asset(
                            AppImages.slideButtonRight,
                            height: 34.h,
                            width: 34.w,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
