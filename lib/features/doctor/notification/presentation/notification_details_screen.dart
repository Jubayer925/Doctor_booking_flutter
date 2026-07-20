import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/features/doctor/notification/model/view_noti_detail_model.dart';
import 'package:weslley_brito/networks/api_acess.dart';
import '../../../../common_widgets/custom_appbar.dart';
import '../../../../helpers/ui_helpers.dart';

class NotificationDetailsScreen extends StatefulWidget {
  final dynamic id;
  const NotificationDetailsScreen({super.key, required this.id});

  @override
  State<NotificationDetailsScreen> createState() => _NotificationDetailsScreenState();
}

class _NotificationDetailsScreenState extends State<NotificationDetailsScreen> {

  @override
  void initState() {
    // TODO: implement initState
    doctorNotificationDetailRxObj.getNotificationDetail(widget.id);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cFFFFFF,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalSpace(17.h),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: const CustomAppbar(title: "Details"),
            ),
            UIHelper.verticalSpace(20.h),

            StreamBuilder<ViewNotificationDetailsModel>(
                stream: doctorNotificationDetailRxObj.dataFetcher,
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

                  final value = snapshot.data?.data;

                  return Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDetailTile("Specialization", value?.specialization ?? ""),
                          _buildDetailTile("Complaint", value?.complaint ?? ""),
                          _buildDetailTile("Pain Level", value?.painLevel.toString() ?? ""),
                          _buildDetailTile("Consultation Date", value?.consultationDate.toString() ?? ""),
                          _buildDetailTile("Status", value?.status ?? ""),
                          _buildDetailTile("Patient Name", value?.patient?.name ?? ""),
                          _buildDetailTile("Payment Status", value?.paymentStatus ?? ""),
                          _buildDetailTile("Fee Amount", "\$${value?.feeAmount ?? ""}"),
                          _buildDetailTile("Final Amount", "\$${value?.finalAmount ?? ""}"),
                        ],
                      ),
                    ),
                  );
                }),

          ],
        ),
      ),
    );
  }

  Widget _buildDetailTile(String label, String value) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: AppColor.cf7f7f7,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$label: ",
            style: TextStyle(
              fontSize: 15.sp,
              fontWeight: FontWeight.w600,
              color: AppColor.c000000,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w400,
                color: AppColor.c000000,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
