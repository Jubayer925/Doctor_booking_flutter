import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/common_widgets/custom_appbar.dart';
import 'package:weslley_brito/features/client/notifications/model/client_notification_model.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import 'package:weslley_brito/networks/api_acess.dart';
import '../../../../assets_helper/app_fonts.dart';

class ClientNotification extends StatefulWidget {
  const ClientNotification({super.key});

  @override
  State<ClientNotification> createState() => _ClientNotificationState();
}

class _ClientNotificationState extends State<ClientNotification> {

  bool isLoading = false;

  @override
  void initState() {
    // TODO: implement initState
    getClientNotificationApiRxObj.getClientNotify();
    super.initState();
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
              StreamBuilder<ClientNotificationModel>(
                  stream: getClientNotificationApiRxObj.dataFetcher,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (snapshot.hasError) {
                      return Center(child: Text('Error: ${snapshot.error}'));
                    }

                    if (!snapshot.hasData || snapshot.data?.data == null || snapshot.data!.data!.isEmpty) {
                      return const Center(child: Text('No  data available.'));
                    }

                    return Expanded(
                      child: ListView.builder(
                          itemCount: snapshot.data?.data?.length,
                          itemBuilder: (context, index) {

                            final value = snapshot.data?.data?[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Container(
                                color: AppColor.cFFFFFF,
                                width: double.infinity,
                                child: Padding(padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              value?.specialization.toString()?? "",
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextFontStyle.urbanist10W600.copyWith(
                                                fontSize: 16.sp,
                                                color: AppColor.c000000,
                                              ),
                                            ),
                                          ),
                                          Column(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              ClipOval(child: Container(
                                                color: value?.readAt == null? Colors.red : Colors.transparent,
                                                height: 4.h,
                                                width: 4.w,
                                              )),
                                            ],
                                          )
                                        ],
                                      ),
                                      UIHelper.verticalSpace(2.h),
                                      Text(
                                        value?.message.toString() ?? "",
                                        style: TextFontStyle.urbanist10W400.copyWith(
                                          fontSize: 14.sp,
                                          color: AppColor.c000000,
                                        ),
                                      ),
                                      UIHelper.verticalSpace(6.h),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            value?.createdAt.toString() ?? "",
                                            style: TextFontStyle.urbanist10W400.copyWith(
                                              fontSize: 12.sp,
                                              color: Color(0xff888E9C),
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap: () async {

                                              setState(() {
                                                isLoading = true;
                                              });

                                              bool success = await clientMarkReadApiRxObj.clientMarkAsRead(value?.id.toString());

                                              setState(() {
                                                isLoading = false;
                                              });

                                              if (success) {
                                                getClientNotificationApiRxObj.getClientNotify();
                                                debugPrint(' ======== Success ✔');
                                              } else {
                                                debugPrint(' ======= Unsuccessful ❌');
                                              }

                                            },
                                            child: Container(
                                              padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8),
                                              decoration: BoxDecoration(
                                                color: Color(0xff18BE52),
                                                borderRadius: BorderRadius.circular(6.r),
                                              ),
                                              alignment: Alignment.center,
                                              child: Text(
                                                "Mark As Read",
                                                style: TextFontStyle.urbanist10W600.copyWith(
                                                  fontSize: 12.sp,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }
                      ),
                    );
                  }),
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
