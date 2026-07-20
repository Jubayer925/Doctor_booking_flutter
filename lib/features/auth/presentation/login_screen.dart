import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/constants/app_constants.dart';
import 'package:weslley_brito/features/auth/widget/google_log.dart';
import 'package:weslley_brito/helpers/di.dart';
import 'package:weslley_brito/helpers/toast.dart';
import 'package:weslley_brito/networks/api_acess.dart';
import '../../../assets_helper/app_colors.dart';
import '../../../assets_helper/app_fonts.dart';
import '../../../assets_helper/app_image.dart';
import '../../../common_widgets/custom_textfeild.dart';
import '../../../helpers/all_routes.dart';
import '../../../helpers/navigation_service.dart';
import '../../../helpers/ui_helpers.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  TextEditingController _emailController = TextEditingController();
  TextEditingController _passController = TextEditingController();
  bool isLoading = false;

  bool _showPassword = true;
  bool isChecked = false;
  final _formKey = GlobalKey<FormState>();

  // Future<void> signInWithGoogle() async {
  //   try{
  //     final GoogleSignIn _googleSignIn = GoogleSignIn(
  //       scopes: ['email', 'profile'],
  //     );
  //      final FirebaseAuth _auth = FirebaseAuth.instance;
  //     final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
  //
  //     if(googleUser == null) {
  //       return;
  //     }
  //
  //     final GoogleSignInAuthentication googleAuth =  await googleUser.authentication;
  //     final idToken = googleAuth.idToken;
  //     final accessToken = googleAuth.accessToken;
  //
  //     print("token is ================= $idToken");
  //
  //   } catch (e) {
  //     print("=======Google Sign-In error: $e");
  //   }
  // }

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
                  /// ====================== App title =============================== ///
                  UIHelper.verticalSpace(35.h),
                  Image.asset(AppImages.appBarImg, height: 56.h, width: 196.w,),

                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          UIHelper.verticalSpace(22.h),
                          Text(
                            "Login to your account",
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            style:  TextFontStyle.urbanist10W600.copyWith(fontSize: 18.sp, color: AppColor.c071431),
                          ),
                          UIHelper.verticalSpace(8.h),
                          Text(
                            "Welcome back, please enter your details",
                            style:  TextFontStyle.urbanist10W400.copyWith(fontSize: 14.sp, color: AppColor.c071431),
                          ),

                          UIHelper.verticalSpace(64.h),

                          /// ======================= Email address ================== ///
                          Text(
                            "Email Address",
                            style:  TextFontStyle.urbanist10W500.copyWith(fontSize: 16.sp, color: AppColor.c071431),
                          ),
                          UIHelper.verticalSpace(8.h),
                          CustomTextField(
                            controller: _emailController,
                            hintText: "example@example.com",
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter an email";
                              } else if (!RegExp(r'^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$')
                                  .hasMatch(value)) {
                                return "Please enter a valid email";
                              }
                              return null;
                            },
                            fieldColor: Colors.transparent,
                            borderColor: Color(0xffebebeb),
                            height: 44.h,
                          ),
                          UIHelper.verticalSpace(23.h),

                          /// ======================= Password ====================== ///
                          Text(
                            "Password",
                            style:  TextFontStyle.urbanist10W500.copyWith(fontSize: 16.sp, color: AppColor.c071431),
                          ),
                          UIHelper.verticalSpace(8.h),
                          CustomTextField(
                            controller: _passController,
                            hintText: "Enter Password",
                            fieldColor: Colors.transparent,
                            borderColor: Color(0xffebebeb),
                            height: 44.h,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter your password";
                              } else if (value.length < 8) {
                                return "Password must be at least 8 characters";
                              }
                              return null;
                            },
                            isPassword: true,
                            obscureText: _showPassword,
                            toggleVisibility: () {
                              setState(() {
                                _showPassword = !_showPassword;
                              });
                            },
                          ),
                          UIHelper.verticalSpace(8.h),

                          /// ======================= Forgot password ================== ///
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              GestureDetector(
                                onTap: () {
                                   NavigationService.navigateTo(Routes.forgotPassScreen);
                                },
                                child: Text(
                                  'Forgot password?',
                                  style:
                                  TextFontStyle.urbanist10W400.copyWith(
                                      color: AppColor.c757575,
                                      fontSize: 14.sp
                                  ),
                                ),
                              ),
                            ],
                          ),
                          UIHelper.verticalSpace(41.h),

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
                          UIHelper.verticalSpace(41.h),

                          /// ======================= Sign In ================== ///
                          AuthButton(text: "Sign In", onTap: () async {

                            if(isChecked ==false) {
                              ToastUtil.showShortToast("Must Agree Terms & Condition");
                              return;
                            }

                            if (_formKey.currentState!.validate())  {

                                setState(() {
                                  isLoading = true;
                                });

                                bool success = await logInApiRxObj.logIn(
                                    email: _emailController.text.trim(),
                                    password: _passController.text.trim(),


                                );

                                setState(() {
                                  isLoading = false;
                                });

                                if (success) {
                                  final data = logInApiRxObj.dataFetcher.value;
                                  final String role = data['data']['user_type'];
                                  final bool isProfileCreate = data['data']["profile_create"];
                                  print( "================= role is: " + role.toString());
                                  print( "================= profile created?? is: " + isProfileCreate.toString());

                                  if(role == 'patient') {
                                    if(isProfileCreate == true) {
                                      NavigationService.navigateToUntilReplacement(Routes.clientBottomNav);
                                    } else {
                                      NavigationService.navigateToUntilReplacement(Routes.createProfile1Screen);
                                    }
                                    appData.write(kKeyIsPatient, true);
                                  } else {
                                    if(isProfileCreate == true) {
                                      NavigationService.navigateToUntilReplacement(Routes.doctorBottomNav);
                                    } else {
                                      NavigationService.navigateToUntilReplacement(Routes.doctorCreateProfile1Screen);
                                    }
                                    appData.write(kKeyIsPatient, false);
                                  }


                                  debugPrint('Login======== Success ✔');
                                } else {
                                  setState(() {
                                    isLoading = false;
                                  });

                                  debugPrint('Login======= Unsuccessful ❌');
                                }


                              print("Form is valid");
                            } else {

                              print("Form is invalid");
                            }

                          }),
                          UIHelper.verticalSpace(66.h),

                          /// ======================= Gmail and apple ================== ///
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  GoogleAuthData.signInWithGoogle(context);
                                },
                                  child: Image.asset(AppImages.googleBox, height: 56.h, width: 105.w,)),
                              UIHelper.horizontalSpace(14.w),
                              Image.asset(AppImages.appleBox, height: 56.h, width: 105.w,),
                            ],
                          ),
                          UIHelper.verticalSpace(26.h),

                          /// ======================= Sign Up ================== ///
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  NavigationService.navigateTo(Routes.signUpScreen);
                                },
                                child: Row(
                                  children: [
                                    Text(
                                      'You Do not have an account? ',
                                      style: TextFontStyle.urbanist10W400
                                          .copyWith(
                                          color: AppColor.c000000,
                                          fontSize: 12.sp
                                      ),
                                    ),
                                    Text(
                                      'Sign UP',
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
