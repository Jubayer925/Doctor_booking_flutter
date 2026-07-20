import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/helpers/toast.dart';
import 'package:weslley_brito/networks/api_acess.dart';

import '../../../../assets_helper/app_fonts.dart';
import '../../../../common_widgets/custom_textfeild.dart';
import '../../../../common_widgets/loading_dialogue.dart';
import '../../../../helpers/ui_helpers.dart';



class SubmitReview extends StatefulWidget {
  final String consultantId;
  final dynamic image;
  final dynamic name;
  const SubmitReview({
    super.key, required this.consultantId, this.image, this.name,
  });

  @override
  State<SubmitReview> createState() => _SubmitReviewState();
}

class _SubmitReviewState extends State<SubmitReview> {

  TextEditingController dateController = TextEditingController();
  TextEditingController reviewController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    
    bool isLoading = false;
    double _rating = 4;

    return Container(
      height: 499.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 40.w,
                  height: 4.h,
                  margin: EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey[400],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ClipOval(
                    child: widget.image == null?
                    Image.asset(AppImages.doctorAvatar, height: 40.h, width: 40.w,
                    ) : Image.network(
                      widget.image.toString(),
                      height: 40.h,
                      width: 40.w,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Icon(Icons.person, size: 40),
                    ), ),
                UIHelper.horizontalSpace(12.w),
                Text(widget.name?? 'Isabella Oliverira', style: TextStyle(fontSize: 14)),
              ],
            ),
            UIHelper.verticalSpace(22.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "How was the experience?",
                  style: TextFontStyle.urbanist10W500.copyWith(
                      fontSize: 16, color: AppColor.c000000
                  ),
                ),
              ],
            ),
            UIHelper.verticalSpace(24.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: RatingBar.builder(
                    initialRating: _rating,
                    minRating: 1,
                    direction: Axis.horizontal,
                    allowHalfRating: false,
                    itemCount: 5,
                    itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                    itemBuilder: (context, _) => const Icon(
                      Icons.star,
                      color: Colors.amber,
                    ),
                    onRatingUpdate: (rating) {
                      setState(() {
                        _rating = rating;
                      });
                    },
                  ),
                ),
              ],
            ),
            UIHelper.verticalSpace(24.h),
            Text(
              "Review",
              style: TextFontStyle.urbanist10W500.copyWith(
                  fontSize: 16, color: AppColor.c000000
              ),
            ),
            UIHelper.verticalSpace(12.h),
            CustomTextField(
              height: 128.h,
              controller: reviewController,
              hintText: "How was the consultation?",
            ),

            Expanded(child: SizedBox()),
            AuthButton(text: "Submit Rating and Review", onTap: () async {

              setState(() {
                isLoading = true;
              });

              if(isLoading == true) { showDialog(
                context: context,
                barrierDismissible: false,
                builder: (_) => const LoadingDialog(
                  loadText: "Sending review...",
                ),
              );
              }

              bool success = await consultationRattingRxObj.postRatting(
                  review: reviewController.text.trim().toString(),
                  rating: _rating.toInt().toString(),
                  consultation_id: widget.consultantId.toString()
              );


              if (success) {
                setState(() {
                  isLoading = false;
                });
                Navigator.of(context, rootNavigator: true).pop();
                debugPrint('Review sent ✔');
                Navigator.of(context).pop();
                ToastUtil.showShortToast("Review Sent");

              } else {
                setState(() {
                  isLoading = false;
                });
                Navigator.of(context, rootNavigator: true).pop();
                debugPrint(' Unsuccessful x');

              }


            }),
            UIHelper.verticalSpace(40.h)
          ],
        ),
      ),
    );
  }
}
