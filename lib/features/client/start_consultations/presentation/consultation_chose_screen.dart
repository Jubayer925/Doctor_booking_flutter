import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import 'package:weslley_brito/helpers/toast.dart';
import '../../../../assets_helper/app_colors.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../common_widgets/custom_appbar.dart';
import '../../../../common_widgets/loading_dialogue.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../../../networks/api_acess.dart';
import '../../profile/model/patients_account_model.dart';

class ConsultationChoseScreen extends StatefulWidget {
  const ConsultationChoseScreen({super.key});

  @override
  State<ConsultationChoseScreen> createState() =>
      _ConsultationChoseScreenState();
}

class _ConsultationChoseScreenState extends State<ConsultationChoseScreen> {
  var selectedId ;
  bool mainSelected = false;
  int? selectedFamilyIndex;
  bool isLoading = false;

  @override
  void initState() {
    // TODO: implement initState
    getPatientAccountsApiRxObj.getPatientAccounts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              UIHelper.verticalSpace(17.h),
              CustomAppbar(title: "Who is getting Consultation?"),
              UIHelper.verticalSpace(10.h),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      UIHelper.verticalSpace(20.h),
                      StreamBuilder<PatientAccountsModel>(
                        stream: getPatientAccountsApiRxObj.dataFetcher,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState == ConnectionState.waiting) {
                            return Center(
                              child: LoadingDialog(
                                loadText: "Loading....",
                                bgColor: Colors.transparent,
                              ),
                            );
                          } else if (snapshot.hasError) {
                            return const Center(child: Text("Something went wrong!"));
                          } else if (!snapshot.hasData ||
                              snapshot.data!.data == null) {
                            return const Center(child: Text("No Profile. found"));
                          } else {
                            final value = snapshot.data?.data?.familyMembers;
                            final myAccount = snapshot.data?.data?.myAccount;
                            return Column(
                              children: [
                                /// ================= Main profile =================== ///
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      mainSelected = true;
                                      selectedFamilyIndex = -1;
                                      selectedId = myAccount?.id;
                                    });
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                        color: mainSelected? Color(0xfff0eef8) : AppColor.cFFFFFF,
                                        border: mainSelected ? Border.all(width: 1, color: Color(0xff9735FE)) : null,
                                        borderRadius: BorderRadius.circular(10)),
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 16, vertical: 24),
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                            children: [
                                              ClipRRect(
                                                child: Image.network(
                                                  myAccount?.profilePhoto
                                                      .toString() ??
                                                      "",
                                                  height: 64.h,
                                                  width: 64.w,
                                                  errorBuilder:
                                                      (context, error, stackTrace) {
                                                    return Image.asset(
                                                      AppImages.placeHolder,
                                                      height: 64.h,
                                                      width: 64.w,
                                                      fit: BoxFit.cover,
                                                    );
                                                  },
                                                  fit: BoxFit.cover,
                                                ),
                                                borderRadius:
                                                BorderRadius.circular(12),
                                              ),
                                              UIHelper.horizontalSpace(12.w),
                                              Column(
                                                crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                                mainAxisAlignment:
                                                MainAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    myAccount?.relationship
                                                        .toString() ??
                                                        "",
                                                    style: TextFontStyle
                                                        .urbanist10W500
                                                        .copyWith(
                                                      fontSize: 14,
                                                      color: Color(0xff6A7283),
                                                    ),
                                                  ),
                                                  UIHelper.verticalSpace(0.h),
                                                  Text(
                                                    myAccount?.name ?? "",
                                                    style: TextFontStyle
                                                        .urbanist10W500
                                                        .copyWith(
                                                      fontSize: 16,
                                                      color: AppColor.c000000,
                                                    ),
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                          Image.asset(
                                            mainSelected
                                                ? AppImages.ckBoxFill
                                                : AppImages.ckBox,
                                            height: 20.h,
                                            width: 20.w,
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                UIHelper.verticalSpace(24.h),

                                /// ====================== Added Family ================== ///
                                ListView.builder(
                                    itemCount: value?.length,
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      final family = value?[index];
                                      return Padding(
                                        padding: const EdgeInsets.only(bottom: 24),
                                        child: GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              mainSelected = false;
                                              selectedFamilyIndex = index;
                                              selectedId = family?.id;
                                            });
                                          },
                                          child: Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                                color: selectedFamilyIndex == index? Color(0xfff0eef8) : AppColor.cFFFFFF,
                                                border: selectedFamilyIndex == index ? Border.all(width: 1, color: Color(0xff9735FE)) : null,
                                                borderRadius:
                                                BorderRadius.circular(10)),
                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 16, vertical: 24),
                                              child: Row(
                                                mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Row(
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                    children: [
                                                      ClipRRect(
                                                        child: Image.network(
                                                          family?.profilePhoto
                                                              .toString() ??
                                                              "",
                                                          height: 64.h,
                                                          width: 64.w,
                                                          errorBuilder: (context,
                                                              error, stackTrace) {
                                                            return Image.asset(
                                                              AppImages.placeHolder,
                                                              height: 64.h,
                                                              width: 64.w,
                                                              fit: BoxFit.cover,
                                                            );
                                                          },
                                                          fit: BoxFit.cover,
                                                        ),
                                                        borderRadius:
                                                        BorderRadius.circular(12),
                                                      ),
                                                      UIHelper.horizontalSpace(12.w),
                                                      Column(
                                                        crossAxisAlignment:
                                                        CrossAxisAlignment.start,
                                                        mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                        children: [
                                                          Text(
                                                            family?.relationship ??
                                                                "",
                                                            style: TextFontStyle
                                                                .urbanist10W500
                                                                .copyWith(
                                                              fontSize: 14,
                                                              color:
                                                              Color(0xff6A7283),
                                                            ),
                                                          ),
                                                          UIHelper.verticalSpace(0.h),
                                                          Text(
                                                            family?.name ?? "",
                                                            style: TextFontStyle
                                                                .urbanist10W500
                                                                .copyWith(
                                                              fontSize: 16,
                                                              color: AppColor.c000000,
                                                            ),
                                                          ),
                                                        ],
                                                      )
                                                    ],
                                                  ),
                                                  Row(
                                                    children: [
                                                      Image.asset(
                                                        selectedFamilyIndex == index
                                                            ? AppImages.ckBoxFill
                                                            : AppImages.ckBox,
                                                        height: 20.h,
                                                        width: 20.w,
                                                      )
                                                    ],
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    }),
                              ],
                            );
                          }
                        },
                      ),
                      UIHelper.verticalSpace(24.h),
                      AuthButton(
                        text: "Continue",
                        onTap: () {

                          if(selectedId == null) {
                            ToastUtil.showLongToast("Please select one");
                            return;
                          }

                          print("id is ================== $selectedId");
                          print("is my account selected? $mainSelected");
                          //NavigationService.navigateTo(Routes.painLevelScreen);
                          NavigationService.navigateToWithArgs(Routes.painLevelScreen,
                              {"mainAccount": mainSelected, "id": selectedId});
                        },
                        isButton: true,
                      ),
                      UIHelper.verticalSpace(100.h),
                    ],
                  ),
                ),
              ),
            ],
          )
        ),
      ),
    );
  }
}
