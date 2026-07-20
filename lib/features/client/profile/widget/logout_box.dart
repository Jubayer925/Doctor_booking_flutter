import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import 'package:weslley_brito/networks/api_acess.dart';

import '../../../../assets_helper/app_colors.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../helpers/ui_helpers.dart';

void logoutDialogueBox(BuildContext context, Function(bool) onLogout) {

  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: "Exit Group?",
    transitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (context, animation, secondaryAnimation) {
      return Center(
        child: Material(
          color: Colors.transparent,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              width: MediaQuery.of(context).size.width * 0.9,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: AppColor.cFFFFFF,
                borderRadius: BorderRadius.circular(30.r),
              ),
              child: SingleChildScrollView(
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Logging Out?',
                        textAlign: TextAlign.start,
                        style: TextFontStyle.urbanist10W600.copyWith(
                          color: Colors.black54,
                          fontSize: 20
                        ),
                      ),
                      UIHelper.verticalSpace(20.h),
                      Text(
                        'Are you sure want to Log out from your account?',
                        textAlign: TextAlign.start,
                        style: TextFontStyle.urbanist10W600.copyWith(
                          color: Colors.black45,
                          fontSize: 16
                        ),
                      ),
                      UIHelper.verticalSpace(30.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          SizedBox(
                            width: 98.w,
                            child: AuthButton(
                              text: "Cancel",
                              color: Colors.blueGrey,
                              onTap: () {
                                Navigator.of(context).pop();
                              },
                            ),
                          ),
                          UIHelper.horizontalSpace(10.w),
                          SizedBox(
                            width: 98.w,
                            child: AuthButton(
                              text: "Done",
                              onTap: () async {
                                Navigator.of(context).pop();
                                onLogout(true);
                                bool success = await logOutApiRxObj.logout();
                                onLogout(false);

                                if (success) {
                                  NavigationService.navigateTo(Routes.loginScreen);
                                  debugPrint('Logout ======== Success ✔');
                                } else {
                                  Navigator.of(context).pop();
                                  debugPrint('Logout ======= Unsuccessful ❌');
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                      UIHelper.verticalSpace(20.h),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    },
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      return ScaleTransition(
        scale: Tween<double>(begin: 0.8, end: 1.0).animate(
          CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
        ),
        child: child,
      );
    },
  );
}
