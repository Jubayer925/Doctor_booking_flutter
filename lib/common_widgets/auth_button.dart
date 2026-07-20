import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import '../assets_helper/app_image.dart';

class AuthButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final double? height;
  final double? width;
  final Color? color;
  final dynamic icon;
  final TextStyle? textStyle;
  final double? borderRadius;
  final double? elevation;
  final bool isButton; // <-- New field to show optional image

  const AuthButton({
    Key? key,
    required this.text,
    required this.onTap,
    this.height,
    this.width,
    this.color,
    this.textStyle,
    this.borderRadius,
    this.elevation,
    this.icon,
    this.isButton = false, // <-- default false
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        elevation: elevation ?? 2,
        backgroundColor: Colors.transparent,
        padding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 10),
        ),
      ),
      child: Container(
        height: height ?? 44.h,
        width: width ?? double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color ??  Color(0xffaf95fa),
          borderRadius: BorderRadius.circular(borderRadius ?? 10),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: textStyle ??
                  TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColor.cFFFFFF,
                  ),
            ),
            if (isButton) ...[
              SizedBox(width: 8.w),
              Image.asset(
                icon?? AppImages.buttonArrow,
                height: 24.h,
                width: 24.w,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
