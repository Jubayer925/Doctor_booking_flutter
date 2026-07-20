import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/toast.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_icons.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../client/profile/presentation/edit_profile_screen.dart';

class PendingFinancialScreen extends StatefulWidget {
  final dynamic specializations;
  final dynamic uf;
  final dynamic crm;
  const PendingFinancialScreen({super.key,
    required this.crm,
    required this.uf,
    required this.specializations
  });

  @override
  State<PendingFinancialScreen> createState() => _PendingFinancialScreenState();
}

class _PendingFinancialScreenState extends State<PendingFinancialScreen> {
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
                            fontSize: 16,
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
                  "Make sure that bank account CPF is the same as the CPF registered on the platform!",
                  style: TextFontStyle.urbanist10W400.copyWith(
                    fontSize: 14,
                    color: AppColor.c000000,
                  ),
                ),
              ),
              UIHelper.verticalSpace(18.h),

              /// ========================= Financial Info ===================== ///
              Container(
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
                            .copyWith(fontSize: 16, color: AppColor.c000000),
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
                                SameText(txt: "Bank Account"),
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
              ),

              UIHelper.verticalSpace(24.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: AuthButton(
                  text: "Save Changes",
                  onTap: ()  {

                    if(
                    selectedAccountType == "" ||
                    cpfController.text.isEmpty ||
                    bankNameController.text.isEmpty ||
                    accountController.text.isEmpty ||
                    dvController.text.isEmpty ||
                    currentAccountController.text.isEmpty ||
                    currentDvController.text.isEmpty
                    ) {
                      ToastUtil.showShortToast("Fill the fields");
                    } else {
                      NavigationService.navigateToWithArgs(Routes.pendingPersonalData1, {
                        "uf" : widget.uf,
                        "crm" : widget.crm,
                        "specializations" : widget.specializations,
                        "bankType" : selectedAccountType?.toLowerCase(),
                        "bankName" : bankNameController.text,
                        "bankCpf" : cpfController.text,
                        "bankAccountNumber" : accountController.text,
                        "bankAccountDv" : dvController.text,
                        "currentAccount" : currentAccountController.text,
                        "currentDv" : currentDvController.text
                      });
                    }

                    NavigationService.navigateTo(Routes.pendingPersonalData1);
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
