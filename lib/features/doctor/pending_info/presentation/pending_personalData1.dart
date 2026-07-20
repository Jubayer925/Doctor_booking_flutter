import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_fonts.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import 'package:weslley_brito/helpers/toast.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import '../../../client/profile/presentation/edit_profile_screen.dart';

class PendingPersonalData1 extends StatefulWidget {

  final dynamic bankCpf;
  final dynamic bankType;
  final dynamic bankName;
  final dynamic bankAccountNumber;
  final dynamic bankAccountDv;
  final dynamic currentAccount;
  final dynamic currentDv;
  final dynamic specializations;
  final dynamic uf;
  final dynamic crm;

  const PendingPersonalData1({super.key,
    required this.currentDv,
    required this.bankAccountDv,
    required this.bankAccountNumber,
    required this.bankCpf,
    required this.bankName,
    required this.bankType,
    required this.currentAccount,
    required this.crm,
    required this.uf,
    required this.specializations
  });

  @override
  State<PendingPersonalData1> createState() => _PendingPersonalData1State();
}

class _PendingPersonalData1State extends State<PendingPersonalData1> {

  TextEditingController zipController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController houseController = TextEditingController();
  TextEditingController RoadController = TextEditingController();
  TextEditingController neighbourController = TextEditingController();
  TextEditingController complementController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Expanded(
              child: Container(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      UIHelper.verticalSpace(53.h),
                      Text(
                        "Personal Data",
                        style: TextFontStyle.urbanist10W500.copyWith(
                            fontSize: 20,
                            color: Color(0xff071431)
                        ),
                      ),
                      UIHelper.verticalSpace(8.h),
                      Text(
                        "Make sure that bank account CPF is the same as the CFP registered on the platform!",
                        style: TextFontStyle.urbanist10W400.copyWith(
                            fontSize: 14,
                            color: Color(0xff798090)
                        ),
                      ),
                      UIHelper.verticalSpace(12.h),
                      Image.asset(AppImages.pendingIndicator1, height: 10.h, width: 181.w,),
                      Container(
                        color: Colors.transparent,
                        width: double.infinity,
                        child: Padding(padding: EdgeInsets.symmetric( vertical: 18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Address Information",
                                style: TextFontStyle.urbanist10W600.copyWith(
                                    fontSize: 16, color: AppColor.c000000
                                ),
                              ),
                              UIHelper.verticalSpace(18.h),
                              SameText(
                                txt: "Zipcode",
                              ),
                              UIHelper.verticalSpace(10.h),
                              SameField(
                                hintText: "1200",
                                controller: zipController,
                              ),
                              UIHelper.verticalSpace(16.h),
                              SameText(
                                txt: "Address",
                              ),
                              UIHelper.verticalSpace(10.h),
                              SameField(
                                hintText: "Enter Your Address",
                                controller: addressController,
                              ),
                              UIHelper.verticalSpace(16.h),
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SameText(
                                          txt: "House Number",
                                        ),
                                        UIHelper.verticalSpace(10.h),
                                        SameField(
                                          hintText: "24",
                                          controller: houseController,
                                        ),
                                      ],
                                    ),
                                  ),
                                  UIHelper.horizontalSpace(16.w),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SameText(
                                          txt: "Road",
                                        ),
                                        UIHelper.verticalSpace(10.h),
                                        SameField(
                                          hintText: "45",
                                          controller: RoadController,
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              UIHelper.verticalSpace(16.h),
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SameText(
                                          txt: "Neighborhood",
                                        ),
                                        UIHelper.verticalSpace(10.h),
                                        SameField(
                                          hintText: "Santos",
                                          controller: neighbourController,
                                        ),
                                      ],
                                    ),
                                  ),
                                  UIHelper.horizontalSpace(16.w),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SameText(
                                          txt: "Complement",
                                        ),
                                        UIHelper.verticalSpace(10.h),
                                        SameField(
                                          hintText: "Ondolio",
                                          controller: complementController,
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              UIHelper.verticalSpace(16.h),
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SameText(
                                          txt: "City",
                                        ),
                                        UIHelper.verticalSpace(10.h),
                                        SameField(
                                          hintText: "Rio",
                                          controller: cityController,
                                        ),
                                      ],
                                    ),
                                  ),
                                  UIHelper.horizontalSpace(16.w),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SameText(
                                          txt: "State",
                                        ),
                                        UIHelper.verticalSpace(10.h),
                                        SameField(
                                          hintText: "Rio de Janerio",
                                          controller: stateController,
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                                
                      ),
                                
                      UIHelper.verticalSpace(20.h),
                      AuthButton(text: "Confirm", onTap: () async {
                                
                        print("========= ${widget.crm}");
                        print("========= ${widget.currentDv}");
                        print("========= ${widget.currentAccount}");
                        print("========= ${widget.bankAccountDv}");
                        print("========= ${widget.bankAccountNumber}");
                        print("========= ${widget.specializations}");
                        print("========= uf is : ${widget.uf}");
                        print("========= ${widget.bankCpf}");
                        print("========= ${widget.bankName}");
                        print("========= ${widget.bankType}\n\n");
                                
                        print(zipController.text);
                        print(addressController.text);
                        print(houseController.text);
                        print(RoadController.text);
                        print(neighbourController.text);
                        print(complementController.text);
                        print(cityController.text);
                        print(stateController.text);
                                
                        if(zipController.text.isNotEmpty ||
                            addressController.text.isNotEmpty||
                            houseController.text.isNotEmpty ||
                            RoadController.text.isNotEmpty ||
                            neighbourController.text.isNotEmpty ||
                            complementController.text.isNotEmpty ||
                            cityController.text.isNotEmpty ||
                            stateController.text.isNotEmpty
                        ) {
                                
                          NavigationService.navigateToWithArgs(Routes.addVideoScreen, {
                            "uf" : widget.uf,
                            "crm" : widget.crm,
                            "specializations" : widget.specializations,
                            "bankType" : widget.bankType,
                            "bankName" : widget.bankName,
                            "bankCpf" : widget.bankCpf,
                            "bankAccountNumber" : widget.bankAccountNumber,
                            "bankAccountDv" : widget.bankAccountDv,
                            "currentAccount" : widget.currentAccount,
                            "currentDv" : widget.currentDv,
                            "state" : stateController.text,
                            "city": cityController.text,
                            "complement" : complementController.text,
                            "neighbour" : neighbourController.text,
                            "road" : RoadController.text,
                            "houseNumber" : houseController.text,
                            "address" : addressController.text,
                            "zip" : zipController.text,
                          });
                                
                          // setState(() {
                          //   isLoading = true;
                          // });
                          //
                          // bool success = await medicalInfoVerifyApiRxRxObj.medicalVerifyApi(
                          //   crm: widget.crm,
                          //   uf: widget.uf,
                          //   specialization: widget.specializations,
                          //   cpf_bank: widget.bankCpf,
                          //   bank_name: widget.bankName,
                          //   account_type: widget.bankType,
                          //   account_number: widget.bankAccountNumber,
                          //   dv: widget.bankAccountDv,
                          //   current_account_number: widget.currentAccount,
                          //   current_dv: widget.currentDv,
                          //   zipcode: zipController.text,
                          //   address: addressController.text,
                          //   house_number: houseController.text,
                          //   road_number: RoadController.text,
                          //   neighborhood: neighbourController.text,
                          //   complement: complementController.text,
                          //   city: cityController.text,
                          //   state: stateController.text
                          //
                          // );
                          //
                          // setState(() {
                          //   isLoading = false;
                          // });
                          //
                          // if (success) {
                          //   ToastUtil.showShortToast("Uploaded");
                          //   NavigationService.navigateTo(Routes.doctorBottomNav);
                          //   debugPrint('Response ======== Success ✔');
                          // } else {
                          //   setState(() {
                          //     isLoading = false;
                          //   });
                          //
                          //   debugPrint('Api response ======= Unsuccessful ❌');
                          // }
                                
                        } else {
                          ToastUtil.showShortToast("Please fill all the field");
                        }
                                
                                
                                
                      }),
                                
                    ],
                  ),
                ),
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
