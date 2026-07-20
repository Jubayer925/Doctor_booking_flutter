import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/common_widgets/custom_textfeild.dart';
import 'package:weslley_brito/networks/api_acess.dart';

import '../../../../../assets_helper/app_fonts.dart';
import '../../../../../common_widgets/loading_dialogue.dart';
import '../../../../../helpers/all_routes.dart';
import '../../../../../helpers/navigation_service.dart';
import '../../../../../helpers/ui_helpers.dart';


class ForgotPassScreen extends StatefulWidget {
  const ForgotPassScreen({super.key, });

  @override
  State<ForgotPassScreen> createState() => _ForgotPassScreenState();
}

class _ForgotPassScreenState extends State<ForgotPassScreen> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cFFFFFF,
      body: Padding(
        padding: const EdgeInsets.only(left: 24, top: 76, right: 24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //TODO Login and welcome title
              Text("Forget Password?",
                  style: TextFontStyle.urbanist10W700.copyWith(
                    color: AppColor.c000000,
                    fontSize: 14.sp
                  )),
              SizedBox(height: 30),
              Text("We will send the OTP code to your Email Address for security in forgetting your password",
                  style: TextFontStyle.urbanist10W500.copyWith(
                      color: AppColor.c000000,
                      fontSize: 14.sp
                  )),
              UIHelper.verticalSpace(34.h),

              Padding(
                padding: const EdgeInsets.only(left: 0, right: 0),
                child: CustomTextField(
                  controller: _emailController,
                  hintText: "Email",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter an email";
                    } else if (!RegExp(
                        r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$')
                        .hasMatch(value)) {
                      return "Please enter a valid email";
                    }

                    return null;
                  },
                ),
              ),
              Expanded(child: SizedBox()),

              //TODO Sign In Button
              AuthButton(
                  text: "Continue",
                  onTap: () async {
                    setState(() {
                      isLoading = true;
                    });

                    if (_formKey.currentState!.validate()) {

                      if(isLoading == true) { showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (_) => const LoadingDialog(
                          loadText: "Forgot Pass...",
                        ),
                      );
                      }

                      bool success = await forgotPasswordApiRxObj.forgot(
                          email: _emailController.text
                      );


                      if (success) {
                        setState(() {
                          isLoading = false;
                        });
                        Navigator.of(context, rootNavigator: true).pop();
                        NavigationService.navigateToWithArgs(Routes.forgotOtpScreen, {"email" : _emailController.text.toString()});
                        //ToastUtil.showLongToast(" you are success");
                      } else {
                        setState(() {
                          isLoading = false;
                        });
                        Navigator.of(context, rootNavigator: true).pop();
                        //ToastUtil.showLongToast(" you are failed");
                      }
                    } else {
                      setState(() {
                        isLoading = false;
                      });
                      Navigator.of(context, rootNavigator: true).pop();
                    }
                  }
                 ),
              UIHelper.verticalSpace(50.h),
            ],
          ),
        ),
      ),
    );
  }
}
