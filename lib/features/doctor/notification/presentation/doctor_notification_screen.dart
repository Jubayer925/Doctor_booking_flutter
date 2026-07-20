import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/common_widgets/custom_appbar.dart';
import 'package:weslley_brito/features/doctor/notification/model/doctor_notification_model.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import 'package:weslley_brito/helpers/toast.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import 'package:weslley_brito/networks/api_acess.dart';

import '../../../../assets_helper/app_fonts.dart';

class DoctorNotification extends StatefulWidget {
  const DoctorNotification({super.key});

  @override
  State<DoctorNotification> createState() => _DoctorNotificationState();
}


class _DoctorNotificationState extends State<DoctorNotification> {

  @override
  void initState() {
    super.initState();
    getDoctorNotificationApiRxObj.getDoctorNotify();

  }
  bool isLoading = false;

  Widget _buildActionButton(String text, Color color, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(6.r),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextFontStyle.urbanist10W600.copyWith(
              fontSize: 12.sp,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: Stack(
        children: [
          SafeArea(child: Column(
            children: [
              UIHelper.verticalSpace(17.h),
              Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: CustomAppbar(title: "Notifications")),
              UIHelper.verticalSpace(30.h),
              Expanded(
                child: StreamBuilder<DoctorNotificationModel>(
                    stream: getDoctorNotificationApiRxObj.dataFetcher,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      }

                      if (!snapshot.hasData || snapshot.data?.data == null || snapshot.data!.data!.isEmpty) {
                        return const Center(child: Text('No Notification available.'));
                      }

                      final value = snapshot.data?.data;

                      return ListView.builder(
                          itemCount: value?.length,
                          itemBuilder: (context, index) {

                            final item = value?[index];

                            return  Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Container(
                                color: AppColor.cFFFFFF,
                                width: double.infinity,
                                child: Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              item?.specialization ?? "",
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextFontStyle.urbanist10W600.copyWith(
                                                fontSize: 16,
                                                color: AppColor.c000000,
                                              ),
                                            ),
                                          ),
                                          Column(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              ClipOval(
                                                child: Container(
                                                  color: item?.readAt == null? Colors.red : Colors.transparent,
                                                  height: 4.h, width: 4.w,
                                                ),
                                              )
                                            ],
                                          )
                                        ],
                                      ),
                                      UIHelper.verticalSpace(2.h),
                                      Text(
                                        item?.message ?? "",
                                        style: TextFontStyle.urbanist10W400.copyWith(
                                          fontSize: 14,
                                          color: AppColor.c000000,
                                        ),
                                      ),
                                      UIHelper.verticalSpace(6.h),
                                      Text(
                                        item?.createdAt.toString() ?? "",
                                        style: TextFontStyle.urbanist10W400.copyWith(
                                          fontSize: 12,
                                          color: const Color(0xff888E9C),
                                        ),
                                      ),
                                      UIHelper.verticalSpace(10.h),

                                      /// === Buttons Row ===
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                         // item?.consultationStatus == "in-progress"? _buildActionButton("Accept", Color(0xff18BE52), () async {
                                         //   setState(() {
                                         //     isLoading = true;
                                         //   });
                                         //
                                         //   bool success = await acceptConsultationRxObj.acceptConsultation(item?.consultationId.toString());
                                         //
                                         //   setState(() {
                                         //     isLoading = false;
                                         //   });
                                         //
                                         //   if (success) {
                                         //     ToastUtil.showShortToast("Accepted\nStart therapy from Consultations");
                                         //     getDoctorNotificationApiRxObj.getDoctorNotify();
                                         //     debugPrint(' ======== Success ✔');
                                         //   } else {
                                         //     debugPrint(' ======= Unsuccessful ❌');
                                         //   }
                                         // }) : Expanded(child: SizedBox()),
                                         //  UIHelper.horizontalSpace(8.w),
                                         //  _buildActionButton("View", Color(0xff1976D2), () {
                                         //    NavigationService.navigateToWithArgs(Routes.notificationDetailsScreen, {"id" : item?.consultationId});
                                         //  }),
                                         //  UIHelper.horizontalSpace(8.w),
                                          _buildActionButton("Mark as Read", AppColor.c888E9C, () async {

                                            setState(() {
                                              isLoading = true;
                                            });

                                            bool success = await doctorMarkReadApiRxObj.markAsRead(item?.id.toString());

                                            setState(() {
                                              isLoading = false;
                                            });

                                            if (success) {
                                              getDoctorNotificationApiRxObj.getDoctorNotify();
                                              debugPrint(' ======== Success ✔');
                                            } else {
                                              debugPrint(' ======= Unsuccessful ❌');
                                            }
                                          }),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }
                      );
                    }),
              )
            ],
          )),
          if (isLoading)
            Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.black.withOpacity(0.4),
              child: const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
            ),
        ],
      )
    );
  }
}
