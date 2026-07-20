import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:weslley_brito/networks/api_acess.dart';

import '../../../../../assets_helper/app_colors.dart';
import '../../../../../assets_helper/app_fonts.dart';
import '../../../../../assets_helper/app_image.dart';


class ForgotOtpScreen extends StatefulWidget {
  final String email;
  const ForgotOtpScreen({super.key, required this.email});

  @override
  State<ForgotOtpScreen> createState() => _ForgotOtpScreenState();
}

class _ForgotOtpScreenState extends State<ForgotOtpScreen> {

  Timer? _timer;
  int _start = 50;
  bool _canResend = false;
  bool isLoading = false;
  dynamic otpCode;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    setState(() {
      _canResend = false;
      _start = 50;
    });

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_start == 0) {
        setState(() {
          _canResend = true;
        });
        timer.cancel();
      } else {
        setState(() {
          _start--;
        });
      }
    });
  }

  void _resendCode() async {
    if (_canResend)  {

      setState(() {
        isLoading = true;
      });

      bool success = await resendOtpApiRxObj.resend(
        email: widget.email,
      );

      setState(() {
        isLoading = false;
      });

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("OTP resend to your mail")));
        debugPrint('resend ======== Success ✔');
      } else {

        debugPrint('resend ======= Unsuccessful ❌');
      }

      print("============== resend possible");
      _startTimer();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColor.cFFFFFF,
        body: Stack(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIHelper.verticalSpace(125.h),
                  Image.asset(AppImages.appBarImg, height: 56.h, width: 196.w,),
                  UIHelper.verticalSpace(16.h),
                  Text(
                    "Verify your OTP",
                    textAlign: TextAlign.center,
                    style:  TextFontStyle.urbanist10W600.copyWith(fontSize: 18.sp, color: AppColor.c071431),
                  ),
                  UIHelper.verticalSpace(8.h),
                  Text(
                    "Enter the confirmation code sent to:\n${widget.email}",
                    style:  TextFontStyle.urbanist10W400.copyWith(fontSize: 14.sp, color: AppColor.c071431),
                  ),
                  UIHelper.verticalSpace(34.h),
                  OtpTextField(
                    contentPadding: EdgeInsets.all(25),
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    enabled: true,
                    numberOfFields: 4,
                    fieldWidth: 71.92.w,
                    fieldHeight: 71.92.h,
                    borderRadius: BorderRadius.circular(7.38.r),
                    showFieldAsBox: true,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    filled: true,
                    fillColor: AppColor.cFFFFFF,
                    borderWidth: 1.0.w,
                    enabledBorderColor: Color(0xffDFDFDF),
                    borderColor: Colors.black,
                    focusedBorderColor: Colors.black,
                    textStyle: TextFontStyle.urbanist10W400.copyWith(color: AppColor.blackColor, fontSize: 24),
                    onCodeChanged: (String code) {
                      setState(() {
                        otpCode = code;
                      });
                    },
                    onSubmit: (String verificationCode) {
                      setState(() {
                        otpCode = verificationCode;
                      });
                      print("Entered OTP: $otpCode");
                    },
                  ),
                  UIHelper.verticalSpace(18.h),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          InkWell(
                            onTap: _canResend ? _resendCode : null,
                            child: Text(
                              'Resend Code',
                              style: TextFontStyle.urbanist10W400
                                  .copyWith(
                                color: _canResend
                                    ? AppColor.c212B36
                                    : Colors.grey,
                                fontSize: 14.sp,
                              ),
                            ),
                          ),
                          const SizedBox(width: 5),
                          if (!_canResend)
                            Text(
                              'In $_start second${_start != 1 ? 's' : ''}',
                              style: TextFontStyle.urbanist10W400
                                  .copyWith(
                                color: AppColor.c637381,
                                fontSize: 14,
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),

                  UIHelper.verticalSpace(34.h),
                  AuthButton(text: "Verify", onTap: () async {
                    if(otpCode == null ) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please enter OTP code")));
                    } else {

                      setState(() {
                        isLoading = true;
                      });

                      bool success = await verifyOtpApiRxObj.verifyOtp(
                        email: widget.email,
                        otp: otpCode.toString(),
                      );

                      setState(() {
                        isLoading = false;
                      });

                      if (success) {
                        final data = verifyOtpApiRxObj.dataFetcher.value;
                        final dynamic token = data['data']['token'];
                        NavigationService.navigateToWithArgs(Routes.resetPassScreen, {'email' : widget.email, 'resetToken' : token.toString()});

                        debugPrint('Otp Verify ======== Success ✔');

                      } else {

                        debugPrint('OTP verify ======= Unsuccessful ❌');
                      }


                    }
                  })

                ],
              ),
            ),
            if (isLoading)
              Container(
                width: double.infinity,
                height: double.infinity,
                color: Colors.black.withValues(alpha: 0.4),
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
