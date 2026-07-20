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


class ResetPassScreen extends StatefulWidget {
  final dynamic email;
  final dynamic resetToken;
  const ResetPassScreen({super.key, required this.email, required this.resetToken});

  @override
  State<ResetPassScreen> createState() => _ResetPassScreenState();
}

class _ResetPassScreenState extends State<ResetPassScreen> {

  TextEditingController passController = TextEditingController();
  TextEditingController rePassController = TextEditingController();

  bool _showPassword = false;
  bool _showRePassword = false;
  final _formKey = GlobalKey<FormState>();

  bool passObsecured = true;
  bool rePassObsecured = true;
  bool isLoading = false;

  @override
  void initState() {
    // TODO: implement initState
    print(widget.email);
    print(widget.resetToken);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 24, top: 76, right: 24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //TODO Login and welcome title
              Text("Reset Password",
                  style: TextFontStyle.urbanist10W700.copyWith(
                    color: AppColor.c000000,
                    fontSize: 14.sp
                  )),
              SizedBox(height: 10),
              Text("Please enter your updated password",
                  style: TextFontStyle.urbanist10W500.copyWith(
                    fontSize: 14.sp, color: AppColor.c000000
                  )),
              UIHelper.verticalSpace(34.h),

              Padding(
                  padding: const EdgeInsets.only(left: 0, right: 0),
                  child: CustomTextField(
                    controller: passController,
                    hintText: "Enter Password",
                    fieldColor: Colors.transparent,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter your password";
                      } else if (value.length < 8) {
                        return "Password must be at least 8 characters";
                      }
                      return null;
                    },
                    borderColor: Color(0xffebebeb),
                    height: 44.h,
                    isPassword: true,
                    obscureText: _showPassword,
                    toggleVisibility: () {
                      setState(() {
                        _showPassword = !_showPassword;
                      });
                    },
                  ),
              ),
              UIHelper.verticalSpace(16.h),

              //TODO Password field
              Padding(
                  padding: const EdgeInsets.only(left: 0, right: 0),
                  child: CustomTextField(
                    controller: rePassController,
                    hintText: "Re-Enter Password",
                    fieldColor: Colors.transparent,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter your password";
                      } else if (value.length < 8) {
                        return "Password must be at least 8 characters";
                      } else if (passController.text != rePassController.text) {
                        return "Password Mismatch";
                      }
                      return null;
                    },
                    borderColor: Color(0xffebebeb),
                    isPassword: true,
                    obscureText: _showRePassword,
                    toggleVisibility: () {
                      setState(() {
                        _showRePassword = !_showRePassword;
                      });
                    },
                    height: 44.h,
                  ),
              ),
              Expanded(child: SizedBox()),

              //TODO Sign In Button
              AuthButton(
                  text: "Reset",
                  onTap: () async {
                    print(("============== token is:" + widget.resetToken.toString()));
                    setState(() {
                      isLoading = true;
                    });
                    if (_formKey.currentState!.validate()) {
                      if(isLoading == true) { showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (_) => const LoadingDialog(),
                      );
                      }
                      bool success = await resetPasswordApiRxObj.reset(
                          password_confirmation: rePassController.text,
                          password: passController.text,
                          email: widget.email.toString(),
                          token: widget.resetToken.toString()
                      );

                      if (success) {
                        setState(() {
                          isLoading = false;
                        });
                        Navigator.of(context, rootNavigator: true).pop();
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Success!! Please Login To Continue")));
                        await Future.delayed(const Duration(seconds: 2));
                        NavigationService.navigateTo(Routes.loginScreen);
                        //ToastUtil.showLongToast(" you are success");
                      } else {
                        setState(() {
                          isLoading = false;
                        });
                        Navigator.of(context, rootNavigator: true).pop();
                        //ToastUtil.showLongToast(" you are failed");
                      }
                    } else {

                    }
                  },
                ),

              UIHelper.verticalSpaceLarge,
            ],
          ),
        ),
      ),
    );
  }
}
