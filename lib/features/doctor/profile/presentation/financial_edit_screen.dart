import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_icons.dart';
import '../../../../common_widgets/loading_dialogue.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/api_acess.dart';
import '../../../client/profile/presentation/edit_profile_screen.dart';
import '../model_data/financial_model.dart';

class FinancialInfoEditScreen extends StatefulWidget {
  const FinancialInfoEditScreen({super.key});

  @override
  State<FinancialInfoEditScreen> createState() => _FinancialInfoEditScreenState();
}

class _FinancialInfoEditScreenState extends State<FinancialInfoEditScreen> {
  TextEditingController cpfController = TextEditingController();
  TextEditingController bankNameController = TextEditingController();
  TextEditingController accountController = TextEditingController();
  TextEditingController dvController = TextEditingController();
  TextEditingController currentAccountController = TextEditingController();
  TextEditingController currentDvController = TextEditingController();

  bool isLoading = false;

  List<String> accountTypes = ['Savings', 'Checking'];
  String? selectedAccountType;

  @override
  void initState() {
    getFinancialInfoRxObj.getFinancialInfo();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: SafeArea(
        child: SingleChildScrollView(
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
                            NavigationService.goBack();
                          },
                          child: SvgPicture.asset(
                            AppIcons.appBarArrow,
                            height: 24.h,
                            width: 24.w,
                          ),
                        ),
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
                  ],
                ),
              ),
              UIHelper.verticalSpace(36.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  "If you change any information here, your account will return to pending and awaiting verification",
                  style: TextFontStyle.urbanist10W400.copyWith(
                    fontSize: 14.sp,
                    color: AppColor.c000000,
                  ),
                ),
              ),
              UIHelper.verticalSpace(18.h),

              /// ========================= Financial Info ===================== ///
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
                    return const Center(child: Text("No Data found"));
                  } else {
                    final data = snapshot.data?.data?.financialInformation;
                    cpfController.text = data?.cpf ?? "";
                    bankNameController.text = data?.bank ?? "";
                    accountController.text = data?.accountNumber ?? "";
                    dvController.text = data?.dv ?? "";
                    currentAccountController.text = data?.currentAccountNumber ?? "";
                    currentDvController.text = data?.currentDv ?? "";

                    // Set selected dropdown value from API (capitalized)
                    if (data?.accountType != null && selectedAccountType == null) {
                      selectedAccountType = accountTypes.firstWhere(
                            (type) => type.toLowerCase() == data!.accountType!.toLowerCase(),
                        orElse: () => accountTypes.first,
                      );
                    }


                    return Container(
                      color: AppColor.cFFFFFF,
                      width: double.infinity,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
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
                              hintText: "Enter cpf",
                              controller: cpfController,
                            ),
                            UIHelper.verticalSpace(16.h),
                            SameText(txt: "Bank"),
                            UIHelper.verticalSpace(10.h),
                            SameField(
                              hintText: "Bank name",
                              controller: bankNameController,
                            ),
                            UIHelper.verticalSpace(16.h),
                            SameText(txt: "Account Type"),
                            UIHelper.verticalSpace(10.h),
                            DropdownButtonFormField<String>(
                              value: selectedAccountType,
                              items: accountTypes.map((type) {
                                return DropdownMenuItem<String>(
                                  value: type,
                                  child: Text(type),
                                );
                              }).toList(),
                              decoration: InputDecoration(
                                hintText: "Select Account Type",
                                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide(width: 1, color: Color(0xffe0e0e0)),
                                ),
                              ),
                              onChanged: (value) {
                                setState(() {
                                  selectedAccountType = value;
                                });
                              },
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
                                        hintText: "",
                                        controller: accountController,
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
                                        hintText: "",
                                        controller: dvController,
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
                                        hintText: "",
                                        controller: currentAccountController,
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
                                        hintText: "",
                                        controller: currentDvController,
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
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: AuthButton(
                  text: "Save Changes",
                  onTap: () async {
                    setState(() {
                      isLoading = true;
                    });

                    if (isLoading == true) {
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (_) => const LoadingDialog(
                          loadText: "Updating...",
                        ),
                      );
                    }

                    bool success = await editFinancialApiRxObj.editFinancial(
                      cpf_bank: cpfController.text,
                      bank_name: bankNameController.text,
                      account_type: selectedAccountType?.toLowerCase() ?? "",
                      account_number: accountController.text,
                      dv: dvController.text,
                      current_account_number: currentAccountController.text,
                      current_dv: currentDvController.text,
                    );

                    Navigator.of(context, rootNavigator: true).pop();

                    if (success) {
                      setState(() {
                        isLoading = false;
                      });
                      NavigationService.navigateTo(Routes.doctorBottomNav);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Edit Success")),
                      );
                    } else {
                      setState(() {
                        isLoading = false;
                      });
                      ToastUtil.showLongToast("You are failed");
                    }
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
