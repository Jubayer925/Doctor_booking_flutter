import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../helpers/ui_helpers.dart';

class AdminChatWidget extends StatelessWidget {
  final String message, senderName;
  const AdminChatWidget({
    super.key,
    required this.message,
    required this.senderName,
  });

  @override
  Widget build(BuildContext context) {
    if (message.toString().isEmpty || message.toString() == "null") {
      return SizedBox.shrink();
    }

    return Container(
      margin: EdgeInsets.symmetric(vertical: 5.w),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            senderName,
            style: TextFontStyle.textStyle12PoppinsW400.copyWith(
              color: Colors.white,
            ),
          ),
          UIHelper.verticalSpace(5.h),
          Container(
            width: message.length < 40 ? null : 280.w,
            decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.83),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(16.r),
                  bottomLeft: Radius.circular(16.r),
                  bottomRight: Radius.circular(16.r),
                )),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            child: Text(
              message,
              style: TextFontStyle.textStyle12PoppinsW400.copyWith(
                  fontWeight: FontWeight.bold, fontSize: 14.sp),
            ),
          )
        ],
      ),
    );
  }
}