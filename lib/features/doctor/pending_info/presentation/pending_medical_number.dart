import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_fonts.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import 'package:weslley_brito/helpers/toast.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import '../../../../common_widgets/custom_textfeild.dart';
import '../../../client/profile/presentation/edit_profile_screen.dart';

class PendingMedicalNumber extends StatefulWidget {
  const PendingMedicalNumber({super.key});

  @override
  State<PendingMedicalNumber> createState() => _PendingMedicalNumberState();
}

class _PendingMedicalNumberState extends State<PendingMedicalNumber> {

  TextEditingController ufController = TextEditingController();
  TextEditingController crmController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UIHelper.verticalSpace(53.h),
            Text(
              "Additional medical record number",
              style: TextFontStyle.urbanist10W500.copyWith(
                fontSize: 20,
                color: Color(0xff071431)
              ),
            ),
            UIHelper.verticalSpace(8.h),
            Text(
              "Fill in your medical record number",
              style: TextFontStyle.urbanist10W400.copyWith(
                  fontSize: 14,
                  color: Color(0xff798090)
              ),
            ),
            UIHelper.verticalSpace(48.h),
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
                        controller: crmController,
                        hintText: "3222",
                        fieldColor: Colors.transparent,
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
                        controller: ufController,
                        hintText: "SR",
                        fieldColor: Colors.transparent,
                        borderColor: Color(0xffebebeb),
                        height: 45.h,
                      ),
                    ],
                  ),
                )
              ],
            ),
            Expanded(child: SizedBox()),
            AuthButton(text: "Confirm", onTap: () {
              if(crmController.text.isNotEmpty && ufController.text.isNotEmpty) {
                NavigationService.navigateToWithArgs(Routes.pendingSpecialization, {"uf" : ufController.text, "crm": crmController.text});

              } else {
                ToastUtil.showShortToast("Fill all field");
              }
            }),
            UIHelper.verticalSpace(54.h)
          ],
        ),
      ),
    );
  }
}
