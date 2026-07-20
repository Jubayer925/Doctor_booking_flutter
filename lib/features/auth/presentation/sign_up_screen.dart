import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import 'package:weslley_brito/networks/api_acess.dart';

import '../../../assets_helper/app_colors.dart';
import '../../../assets_helper/app_fonts.dart';
import '../../../assets_helper/app_image.dart';
import '../../../common_widgets/custom_textfeild.dart';
import '../../../helpers/toast.dart';
import '../../../helpers/ui_helpers.dart';


class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {

  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController rePassController = TextEditingController();

  bool _showPassword = true;
  bool _showRePassword = true;
  bool isChecked = false;
  bool isLoading = false;
  String? selectedRole ;
  final List<String> roleList = ['Doctor', 'Patient'];
  final _formKey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cFFFFFF,
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIHelper.verticalSpace(35.h),
                  Image.asset(AppImages.appBarImg, height: 56.h, width: 196.w,),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          UIHelper.verticalSpace(22.h),
                          Text(
                            "Create an account",
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            style:  TextFontStyle.urbanist10W600.copyWith(fontSize: 18.sp, color: AppColor.c071431),
                          ),
                          UIHelper.verticalSpace(8.h),
                          Text(
                            "Sign up now to get started with your account",
                            style:  TextFontStyle.urbanist10W400.copyWith(fontSize: 14.sp, color: AppColor.c071431),
                          ),

                          UIHelper.verticalSpace(31.h),

                          /// ======================= Name ================== ///
                          Text(
                            "Full Name",
                            style:  TextFontStyle.urbanist10W500.copyWith(fontSize: 16.sp, color: AppColor.c071431),
                          ),
                          UIHelper.verticalSpace(8.h),
                          CustomTextField(
                            controller: nameController,
                            hintText: "John Doe",
                            fieldColor: Colors.transparent,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return "Name is required";
                              } else if (value.trim().length < 3) {
                                return "Name must contain at least 3 character";
                              }
                              return null;
                            },
                            borderColor: Color(0xffebebeb),
                            height: 44.h,
                          ),
                          UIHelper.verticalSpace(16.h),

                          /// ======================= Email ====================== ///
                          Text(
                            "Email Address",
                            style:  TextFontStyle.urbanist10W500.copyWith(fontSize: 16.sp, color: AppColor.c071431),
                          ),
                          UIHelper.verticalSpace(8.h),
                          CustomTextField(
                            controller: emailController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter an email";
                              } else if (!RegExp(r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$')
                                  .hasMatch(value)) {
                                return "Please enter a valid email";
                              }
                              return null;
                            },
                            hintText: "example@example.com",
                            fieldColor: Colors.transparent,
                            borderColor: Color(0xffebebeb),
                            height: 44.h,
                          ),
                          UIHelper.verticalSpace(16.h),

                          /// ======================= Number ====================== ///
                          Text(
                            "Phone Number",
                            style:  TextFontStyle.urbanist10W500.copyWith(fontSize: 16.sp, color: AppColor.c071431),
                          ),
                          UIHelper.verticalSpace(8.h),
                          CustomTextField(
                            controller: phoneController,
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(RegExp(r'^\+?[0-9]*$')),
                            ],
                            keyboardType: TextInputType.phone,
                            hintText: "Enter your number",
                            fieldColor: Colors.transparent,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return "Phone number is required";
                              } else if (value.trim().length < 10) {
                                return "Phone number must be at least 10 digits";
                              }
                              return null;
                            },
                            borderColor: Color(0xffebebeb),
                            height: 44.h,
                          ),
                          UIHelper.verticalSpace(16.h),


                          /// ======================= Password ====================== ///
                          Text(
                            "Password",
                            style:  TextFontStyle.urbanist10W500.copyWith(fontSize: 16.sp, color: AppColor.c071431),
                          ),
                          UIHelper.verticalSpace(8.h),
                          CustomTextField(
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
                          UIHelper.verticalSpace(16.h),

                          /// ======================= Confirm Pass ====================== ///
                          Text(
                            "Confirm Password",
                            style:  TextFontStyle.urbanist10W500.copyWith(fontSize: 16.sp, color: AppColor.c071431),
                          ),
                          UIHelper.verticalSpace(8.h),
                          CustomTextField(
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
                          UIHelper.verticalSpace(16.h),


                          /// ======================= Role Dropdown ====================== ///
                          Text(
                            "Select Role",
                            style: TextFontStyle.urbanist10W500.copyWith(fontSize: 16.sp, color: AppColor.c071431),
                          ),
                          UIHelper.verticalSpace(8.h),
                          Container(
                            height: 44.h,
                            padding: EdgeInsets.symmetric(horizontal: 12.w),
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              border: Border.all( width: 1,color: const Color(0xffebebeb)),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: selectedRole,
                                hint: Text(
                                  "Select your role",
                                  style: TextFontStyle.urbanist10W400.copyWith(
                                    color: AppColor.c979797,
                                    fontSize: 14,
                                  ),
                                ),
                                isExpanded: true,
                                icon: const Icon(Icons.keyboard_arrow_down_rounded),
                                items: roleList.map((String role) {
                                  return DropdownMenuItem<String>(
                                    value: role,
                                    child: Text(
                                      role,
                                      style: TextFontStyle.urbanist10W500.copyWith(
                                        fontSize: 14,
                                        color: AppColor.c071431,
                                      ),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (String? newValue) {
                                  setState(() {
                                    selectedRole = newValue!;
                                  });
                                },
                              ),
                            ),
                          ),
                          UIHelper.verticalSpace(16.h),


                          /// ======================= Terms and condition ================== ///
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    isChecked = !isChecked;
                                  });
                                },
                                child: Row(
                                  children: [
                                    Container(
                                      width: 16.w,
                                      height: 16.h,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: AppColor.c979797,
                                          width: 1.w,
                                        ),
                                        borderRadius: BorderRadius.circular(4.r),
                                        color: isChecked
                                            ? Color(0xffaf95fa)
                                            : AppColor.cFFFFFF,
                                      ),
                                      child: isChecked
                                          ? Icon(Icons.check,
                                          size: 12.w, color: Colors.white)
                                          : null,
                                    ),
                                    UIHelper.horizontalSpace(6.w),
                                    Text(
                                      'I have read and agree the ',
                                      style: TextFontStyle.urbanist10W400
                                          .copyWith(
                                          color: AppColor.c000000,
                                          fontSize: 12.sp
                                      ),
                                    ),
                                    Text(
                                      'Terms and conditions',
                                      style: TextFontStyle.urbanist10W500
                                          .copyWith(
                                          color: AppColor.c9735FE,
                                          fontSize: 12.sp
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                            ],
                          ),
                          UIHelper.verticalSpace(42.h),

                          /// ======================= Sign Up ================== ///
                          AuthButton(text: "Sign Up", onTap: () async {

                            if(isChecked ==false) {
                              ToastUtil.showShortToast("Must Agree Terms & Condition");
                              return;
                            }

                            if (_formKey.currentState!.validate()) {
                              if(selectedRole == null || selectedRole!.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please select a role")));
                              } else {

                                setState(() {
                                  isLoading = true;
                                });

                                bool success = await registerApiRxObj.register(
                                    email: emailController.text.trim(),
                                    password: passController.text.trim(),
                                    user_type: selectedRole == 'Doctor' ? 'doctor' : 'patient',
                                    name: nameController.text,
                                    password_confirmation: rePassController.text,
                                    terms_and_conditions: isChecked? "1" : "0",
                                    phone_number: phoneController.text

                                );

                                setState(() {
                                  isLoading = false;
                                });

                                if (success) {
                                  NavigationService.navigateToWithArgs(Routes.otpScreen, {'email' : emailController.text, 'role' : selectedRole});
                                  debugPrint('Register ======== Success ✔');
                                } else {

                                  debugPrint('Register ======= Unsuccessful ❌');
                                }
                              }
                            } else {

                            }
                            print(isChecked);
                            //NavigationService.navigateTo(Routes.otpScreen);
                          }),
                          UIHelper.verticalSpace(16.h),

                          /// ======================= Gmail and apple ================== ///
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(AppImages.googleBox, height: 56.h, width: 105.w,),
                              UIHelper.horizontalSpace(14.w),
                              Image.asset(AppImages.appleBox, height: 56.h, width: 105.w,),
                            ],
                          ),
                          UIHelper.verticalSpace(27.h),

                          /// ======================= Sign In ================== ///
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  NavigationService.navigateTo(Routes.loginScreen);
                                },
                                child: Row(
                                  children: [
                                    Text(
                                      'Already have an account? ',
                                      style: TextFontStyle.urbanist10W400
                                          .copyWith(
                                        color: AppColor.c000000,
                                      ),
                                    ),
                                    Text(
                                      'Sign In',
                                      style: TextFontStyle.urbanist10W500
                                          .copyWith(
                                        color: AppColor.c9735FE,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                            ],
                          ),

                          UIHelper.verticalSpace(30.h)


                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (isLoading)
            Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.black.withOpacity(0.4),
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
