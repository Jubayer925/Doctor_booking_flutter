import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_fonts.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/common_widgets/custom_appbar.dart';
import 'package:weslley_brito/helpers/toast.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';

import '../../../../common_widgets/custom_textfeild.dart';
import '../../../../common_widgets/loading_dialogue.dart';
import '../../../../networks/api_acess.dart';
import '../widget/payment_success_dialogue.dart';

class PayConsultationScreen extends StatefulWidget {
  final dynamic patientId;
  final bool mainAccount;
  final dynamic painLabel;
  final dynamic specializedId;
  final dynamic amount;
  final dynamic complaint;

  const PayConsultationScreen(
      {super.key,
      this.patientId,
      required this.mainAccount,
      this.painLabel,
      this.specializedId,
      this.amount, this.complaint});

  @override
  State<PayConsultationScreen> createState() => _PayConsultationScreenState();
}

class _PayConsultationScreenState extends State<PayConsultationScreen> {
  dynamic currentAmount;
  var couponCode = "";
  bool isLoading = false;

  @override
  void initState() {
    // TODO: implement initState
    currentAmount = widget.amount;
    print("==================patient id is: ${widget.patientId}");
    print("==================pain level id is: ${widget.painLabel}");
    print("==================is main account? ${widget.mainAccount}");
    print("==================amount is: ${widget.amount}");
    print("==================specialization id is: ${widget.specializedId}");
    super.initState();
  }

  /// ======================= Stripe show function =============== ///
  Future<void> stripePaymentSheet(String paymentIntentClientSecret) async {
    await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
      paymentIntentClientSecret: paymentIntentClientSecret,
      merchantDisplayName: 'Doutor Facil',
    ));
    await Stripe.instance.presentPaymentSheet().then((value) {
      if (value == null) {

        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => const PaymentSuccessDialog(),
        );
        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(
        //       content: Text('Payment Success',
        //           style: TextStyle(fontSize: 18.sp, color: Colors.white)))
        // );

        //NavigationService.navigateTo(Routes.clientBottomNav);
      }
    }).catchError((e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('Payment Failed',
                style: TextStyle(fontSize: 18.sp, color: Colors.red))),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: SafeArea(
          child: Column(
        children: [
          UIHelper.verticalSpace(17.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: CustomAppbar(title: "Pay for Consultation"),
          ),
          UIHelper.verticalSpace(32.h),
          Container(
            color: AppColor.cFFFFFF,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "R\$",
                        style: TextFontStyle.urbanist10W700.copyWith(
                            fontSize: 24.sp, color: Color(0xff9735FE)),
                      )
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      UIHelper.horizontalSpace(34.w),
                      Text(
                        currentAmount.toString(),
                        style: TextFontStyle.urbanist10W500.copyWith(
                            fontSize: 100.sp, color: AppColor.c000000),
                      )
                    ],
                  ),
                  UIHelper.verticalSpace(4.h),
                  Text(
                    "Estimated response time is 5 minutes, maximum 24 hours",
                    maxLines: 2,overflow: TextOverflow.ellipsis,
                    style: TextFontStyle.urbanist10W400
                        .copyWith(fontSize: 14.sp, color: AppColor.c000000),
                  ),
                ],
              ),
            ),
          ),
          UIHelper.verticalSpace(38.h),
          GestureDetector(
            onTap: () {
              _showCustomBottomSheet(context, widget.specializedId);
            },
            child: Container(
              color: AppColor.cFFFFFF,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "I have a discount Coupon",
                      maxLines: 2,
                      style: TextFontStyle.urbanist10W400
                          .copyWith(fontSize: 16.sp, color: AppColor.c000000),
                    ),
                    Image.asset(
                      AppImages.rightArrow,
                      height: 24.h,
                      width: 24.w,
                    )
                  ],
                ),
              ),
            ),
          ),
          Expanded(child: SizedBox()),
          Container(
            height: 120.h,
            width: double.infinity,
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  UIHelper.verticalSpace(16.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        "\$${currentAmount}",
                        style: TextFontStyle.urbanist10W600
                            .copyWith(fontSize: 16.sp, color: AppColor.c000000),
                      ),
                    ],
                  ),
                  UIHelper.verticalSpace(16.h),
                  AuthButton(
                      text: "Confirm Booking",
                      onTap: () async {

                        setState(() {
                          isLoading = true;
                        });

                        if(isLoading == true) { showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (_) => const LoadingDialog(
                            loadText: "Booking...",
                          ),
                        );
                        }

                        bool success = await bookApiRxObj.bookNow(
                            specialization_id: widget.specializedId,
                            coupon_code: couponCode.toString(),
                            complaint: widget.complaint?? "",
                            pain_level: widget.painLabel,
                            consultation_date: null,
                            consultation_type: "chat",
                            payment_method: "card",
                          patient_id: widget.mainAccount ? widget.patientId : null,
                          patient_member_id: widget.mainAccount ? null : widget.patientId,
                        );

                        setState(() {
                          isLoading = false;
                        });
                        Navigator.of(context).pop();

                        if (success) {
                          setState(() {
                            isLoading = false;
                          });
                          final data = bookApiRxObj.dataFetcher.value;
                          final dynamic secrete = data['data']['client_secret'];
                          print("=================secrete key is: " +
                              secrete.toString());
                          debugPrint('======== Success ✔');
                          stripePaymentSheet(secrete.toString());
                        } else {
                          setState(() {
                            isLoading = false;
                          });
                          debugPrint('======= Unsuccessful ❌');
                        }

                        print(widget.patientId);
                      })
                ],
              ),
            ),
          )
        ],
      )),
    );
  }

  /// Coupon bottom sheet ============================ ///
  void _showCustomBottomSheet(BuildContext context, id) {
    TextEditingController couponController = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent, // to wrap with custom container
      builder: (_) {
        return Container(
          height: 434,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey[400],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                UIHelper.verticalSpace(50.h),
                Text(
                  'Enter your Coupon Code',
                  style: TextStyle(fontSize: 18.sp),
                ),
                UIHelper.verticalSpace(40.h),
                CustomTextField(
                  controller: couponController,
                  fieldColor: Colors.transparent,
                  borderColor: Color(0xffebebeb),
                  height: 80.h,
                ),
                UIHelper.verticalSpace(40.h),
                AuthButton(
                    text: "Submit",
                    onTap: () async {
                      if (couponController.text.isNotEmpty) {
                        setState(() {
                          couponCode = couponController.text;
                        });
                        bool success = await checkCouponApiRxObj.checkCoupon(
                          specialization_id: widget.specializedId.toString(),
                          coupon_code: couponController.text,
                        );

                        if (Navigator.canPop(context)) {
                          Navigator.pop(context);
                        }

                        if (success) {
                          final data = checkCouponApiRxObj.dataFetcher.value;
                          final dynamic finalPrice =
                              data['data']['final_price'];
                          print("================= Og price is: " +
                              finalPrice.toString());
                          debugPrint('======== Success ✔');
                          setState(() {
                            currentAmount = finalPrice;
                          });
                        } else {
                          debugPrint('======= Unsuccessful ❌');
                        }
                      } else {
                        ToastUtil.showShortToast("Please enter Code");
                      }
                    })
                // Add more widgets here
              ],
            ),
          ),
        );
      },
    );
  }
}
