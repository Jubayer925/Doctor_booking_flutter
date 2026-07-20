import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/features/doctor/profile/model_data/financial_model.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import 'package:weslley_brito/networks/api_acess.dart';

import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_icons.dart';
import '../../../../assets_helper/app_image.dart';
import '../../../../common_widgets/loading_dialogue.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../client/profile/presentation/edit_profile_screen.dart';

class FinancialInfoScreen extends StatefulWidget {
  const FinancialInfoScreen({super.key});

  @override
  State<FinancialInfoScreen> createState() => _FinancialInfoScreenState();
}

class _FinancialInfoScreenState extends State<FinancialInfoScreen> {

  @override
  void initState() {
    // TODO: implement initState
    getFinancialInfoRxObj.getFinancialInfo();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: SafeArea(child: SingleChildScrollView(
        child: Column(
          children: [
            UIHelper.verticalSpace(17.h),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                          onTap: () {
                            NavigationService.goBack;
                          },
                          child: SvgPicture.asset(AppIcons.appBarArrow, height: 24.h, width: 24.w,)),
                      UIHelper.horizontalSpace(12.w),
                      Text(
                        "Financial Information",
                        style: TextFontStyle.urbanist10W600.copyWith(
                          fontSize: 16.sp,
                          color: AppColor.c000000,
                        ),
                      )
                    ],
                  ),
                  GestureDetector(
                      onTap: () {
                        NavigationService.navigateTo(Routes.financialInfoEditScreen);
                      },
                      child: Image.asset(AppImages.penEdit, height: 18.h, width: 18.w,)
                  )
                ],
              ),
            ),
            UIHelper.verticalSpace(36.h),


            /// ========================= Medical Record Number ===================== ///
        StreamBuilder<FinancialDetailModel>(
          stream: getFinancialInfoRxObj.dataFetcher,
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
              return const Center(child: Text("No Data. found"));
            } else {

              final data = snapshot.data?.data?.financialInformation;
              return Container(
                color: AppColor.cFFFFFF,
                width: double.infinity,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Bank Information",
                        style: TextFontStyle.urbanist10W600
                            .copyWith(fontSize: 16.sp, color: AppColor.c000000),
                      ),
                      UIHelper.verticalSpace(18.h),
                      SameText(txt: "CPF"),
                      UIHelper.verticalSpace(10.h),
                      SameField(
                        hintText: data?.cpf.toString()?? "",
                        read: true,
                        controller: TextEditingController(),
                      ),
                      UIHelper.verticalSpace(16.h),
                      SameText(txt: "Bank"),
                      UIHelper.verticalSpace(10.h),
                      SameField(
                        hintText: data?.bank.toString()?? "",
                        read: true,
                        controller: TextEditingController(),
                      ),
                      UIHelper.verticalSpace(16.h),
                      SameText(txt: "Account Type"),
                      UIHelper.verticalSpace(10.h),
                      SameField(
                        hintText: data?.accountType.toString()?? "",
                        read: true,
                        controller: TextEditingController(),
                      ),
                      UIHelper.verticalSpace(16.h),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SameText(txt: "Bank"),
                                UIHelper.verticalSpace(10.h),
                                SameField(
                                  hintText: data?.accountNumber.toString()?? "",
                                  read: true,
                                  controller: TextEditingController(),
                                ),
                              ],
                            ),
                          ),
                          UIHelper.horizontalSpace(16.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SameText(txt: "DV"),
                                UIHelper.verticalSpace(10.h),
                                SameField(
                                  hintText: data?.dv.toString()?? "",
                                  read: true,
                                  controller: TextEditingController(),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      UIHelper.verticalSpace(16.h),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SameText(txt: "Current Account"),
                                UIHelper.verticalSpace(10.h),
                                SameField(
                                  hintText: data?.currentAccountNumber.toString()?? "",
                                  read: true,
                                  controller: TextEditingController(),
                                ),
                              ],
                            ),
                          ),
                          UIHelper.horizontalSpace(16.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SameText(txt: "DV"),
                                UIHelper.verticalSpace(10.h),
                                SameField(
                                  hintText: data?.currentDv.toString()?? "",
                                  read: true,
                                  controller: TextEditingController(),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }
          },
        ),

            UIHelper.verticalSpace(24.h),
          ],
        ),
      )),
    );
  }
}
