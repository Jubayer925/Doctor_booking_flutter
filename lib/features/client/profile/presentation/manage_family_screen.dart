import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import 'package:weslley_brito/features/client/profile/model/patients_account_model.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import 'package:weslley_brito/networks/api_acess.dart';

import '../../../../assets_helper/app_colors.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../common_widgets/custom_appbar.dart';
import '../../../../common_widgets/loading_dialogue.dart';
import '../../../../helpers/ui_helpers.dart';

class ManageFamilyScreen extends StatefulWidget {
  const ManageFamilyScreen({super.key});

  @override
  State<ManageFamilyScreen> createState() => _ManageFamilyScreenState();
}

class _ManageFamilyScreenState extends State<ManageFamilyScreen> {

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
      body: SafeArea(child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            UIHelper.verticalSpace(17.h),
            CustomAppbar(title: "Manage Family"),
            UIHelper.verticalSpace(10.h),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [

                    UIHelper.verticalSpace(20.h),
                    /// ================ Stream builder =================== ///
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
                        } else if (!snapshot.hasData || snapshot.data!.data == null) {
                          return const Center(child: Text("No Profile. found"));
                        } else {
                          final value = snapshot.data?.data?.familyMembers;
                          final myAccount = snapshot.data?.data?.myAccount;
                          return Column(
                            children: [

                              /// ================= Main profile =================== ///
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                    color: AppColor.cFFFFFF,
                                    borderRadius: BorderRadius.circular(10)
                                ),
                                child: Padding(padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.center,

                                        children: [
                                          ClipRRect(
                                            child: Image.network(
                                              myAccount?.profilePhoto.toString()?? "", height: 64.h, width: 64.w,
                                              errorBuilder: (context, error, stackTrace) {
                                                return Image.asset(
                                                  AppImages.placeHolder,
                                                  height: 64.h,
                                                  width: 64.w,
                                                  fit: BoxFit.cover,
                                                );
                                              },
                                            ),
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          UIHelper.horizontalSpace(12.w),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              Text(
                                                myAccount?.relationship.toString() ?? "",
                                                style: TextFontStyle.urbanist10W500.copyWith(
                                                  fontSize: 14.sp,
                                                  color: Color(0xff6A7283),
                                                ),
                                              ),
                                              UIHelper.verticalSpace(0.h),
                                              Text(
                                                myAccount?.name?? "",
                                                style: TextFontStyle.urbanist10W500.copyWith(
                                                  fontSize: 16.sp,
                                                  color: AppColor.c000000,
                                                ),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                      Image.asset(AppImages.crown, height: 16.h, width: 16.w,)
                                    ],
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
                                      child: Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                            color: AppColor.cFFFFFF,
                                            borderRadius: BorderRadius.circular(10)
                                        ),
                                        child: Padding(padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.center,

                                                children: [
                                                  ClipRRect(
                                                    child: Image.network(
                                                      family?.profilePhoto.toString()?? "", height: 64.h, width: 64.w,
                                                      errorBuilder: (context, error, stackTrace) {
                                                        return Image.asset(
                                                          AppImages.placeHolder,
                                                          height: 64.h,
                                                          width: 64.w,
                                                          fit: BoxFit.cover,
                                                        );
                                                      },
                                                    ),
                                                    borderRadius: BorderRadius.circular(12),
                                                  ),
                                                  UIHelper.horizontalSpace(12.w),
                                                  Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                    children: [
                                                      Text(
                                                        family?.relationship?? "",
                                                        style: TextFontStyle.urbanist10W500.copyWith(
                                                          fontSize: 14.sp,
                                                          color: Color(0xff6A7283),
                                                        ),
                                                      ),
                                                      UIHelper.verticalSpace(0.h),
                                                      Text(
                                                        family?.name?? "",
                                                        style: TextFontStyle.urbanist10W500.copyWith(
                                                          fontSize: 16.sp,
                                                          color: AppColor.c000000,
                                                        ),
                                                      ),
                                                    ],
                                                  )
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  GestureDetector(
                                                      child: Image.asset(AppImages.penEdit, height: 18.h, width: 18.w,),
                                                      onTap: () {
                                                        NavigationService.navigateToWithArgs(Routes.clientEditFamilyScreen, {'paramsId' : family?.id.toString()});
                                                      }
                                                  ),
                                                  UIHelper.horizontalSpace(24.w),
                                                  GestureDetector(
                                                      onTap: () async {
                                                        setState(() {
                                                          isLoading = true;
                                                        });

                                                        if(isLoading == true) { showDialog(
                                                          context: context,
                                                          barrierDismissible: false,
                                                          builder: (_) => const LoadingDialog(
                                                            loadText: "Delete...",
                                                          ),
                                                        );
                                                        }

                                                        bool success = await deleteFamilyMemberApiRxObj.deleteFamilyMember(
                                                            id: family?.id
                                                        );

                                                        setState(() {
                                                          isLoading = false;
                                                        });
                                                        Navigator.of(context).pop();

                                                        if (success) {
                                                          getPatientAccountsApiRxObj.getPatientAccounts();
                                                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Deleted Successfully")));
                                                          debugPrint('Delete ======== Success ✔');

                                                        } else {
                                                          debugPrint('Delete ======= Unsuccessful ❌');
                                                        }

                                                      },
                                                      child: Image.asset(AppImages.delete, height: 18.h, width: 18.w,)
                                                  ),
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  }
                              ),

                              UIHelper.verticalSpace(24.h),
                              GestureDetector(
                                onTap: () {
                                  NavigationService.navigateTo(Routes.clientAddFamilyScreen);
                                },
                                child: Container(
                                  height: 44.h,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(6),
                                      color: Color(0xfff3f2f7),
                                      border: Border.all(width: 0.5, color: AppColor.c000000)
                                  ),

                                  child: Center(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "Add Family member",
                                          style: TextFontStyle.urbanist10W600.copyWith(
                                            fontSize: 14.sp,
                                            color: AppColor.c000000,
                                          ),
                                        ),
                                        UIHelper.horizontalSpace(24.w),
                                        Image.asset(AppImages.plus, height: 18.h, width: 18.w,)
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              UIHelper.verticalSpace(20.h)
                            ],
                          );
                        }
                      },
                    ),

                  ],
                ),
              ),
            ),
          ],
        )
      )),
    );
  }
}
