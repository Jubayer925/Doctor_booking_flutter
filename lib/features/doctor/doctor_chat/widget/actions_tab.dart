import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/common_widgets/in_app_webView.dart';
import 'package:weslley_brito/constants/app_constants.dart';
import 'package:weslley_brito/features/doctor/doctor_chat/widget/submit_review.dart';
import 'package:weslley_brito/helpers/di.dart';
import 'package:weslley_brito/networks/api_acess.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_icons.dart';
import '../../../../common_widgets/custom_textfeild.dart';
import '../../../../common_widgets/loading_dialogue.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../../client/profile/presentation/profile_screen.dart';
import '../for_mevo/generate_prescription.dart';

class ActionTab extends StatefulWidget {
  final String consultantId;
  final dynamic image;
  final dynamic name;
   ActionTab({super.key, required this.consultantId, this.image, this.name});



  @override
  State<ActionTab> createState() => _ActionTabState();
}

class _ActionTabState extends State<ActionTab> {

  @override
  void initState() {
    // TODO: implement initState
    print("====================== doctor name is${appData.read(kKeyDoctorName)}");
    print("====================== doctor crm is${appData.read(kKeyDoctorCrm)}");
    print("====================== doctor uf is${appData.read(kKeyDoctorUf)}");
    print("====================== patient name is${appData.read(kKeyPatientName)}");
    print("====================== patient name is${appData.read(kKeyPatientName)}");
    print("====================== patient cpf is${appData.read(kKeyPatientCpf)}");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    final MyRepository _repository = MyRepository();
    bool isLoading = false;

    return Expanded(child: Container(
        color: AppColor.cf7f7f7,
        child: Column(
          children: [
            UIHelper.verticalSpace(23.h),
            Container(
              color: AppColor.cFFFFFF,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child:  Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Perform Actions",
                      style: TextFontStyle.urbanist10W600.copyWith(
                          fontSize: 14,
                          color: AppColor.c000000
                      ),
                    ),
                    UIHelper.verticalSpace(8.h),
                    Text(
                      "This is all powered by Mevo",
                      style: TextFontStyle.urbanist10W400.copyWith(
                          fontSize: 12,
                          color: AppColor.c000000
                      ),
                    ),
                    UIHelper.verticalSpace(32.h),
                    ProfileItems(
                      title: "Issue prescription",
                      icon: AppIcons.issue,
                      onclick: () async {

                        setState(() {
                          isLoading = true;
                        });

                        if (isLoading == true) {
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (_) => const LoadingDialog(
                              loadText: "Prescription...",
                            ),
                          );
                        }

                        final result = await _repository.createPrescription();
                        final bool success = result['success'];

                        setState(() {
                          isLoading = false;
                        });
                        Navigator.of(context, rootNavigator: true).pop();

                        if (success) {
                          final url = result['data']["ModalURL"];
                          await Future.delayed(const Duration(milliseconds: 200));
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => WebLaunch(link: url.toString()),
                            ),
                          );

                          print("=======================${result["data"]["ModalURL"]}");

                        } else {

                          print('Failed to create prescription');

                        }
                      },
                    ),
                    Container(
                      height: 1,
                      width: double.infinity,
                      color: Color(0xffE0E0E0),
                    ),
                    // ProfileItems(
                    //   title: "Request examination",
                    //   icon: AppIcons.request,
                    //   onclick: () {
                    //
                    //   },
                    // ),
                    // Container(
                    //   height: 1,
                    //   width: double.infinity,
                    //   color: Color(0xffE0E0E0),
                    // ),
                    ProfileItems(
                      title: "Provide  medical certificates",
                      icon: AppIcons.provide,
                      onclick: () {

                      },
                    ),
                  ],
                ),
              ),
            ),

            Expanded(child: SizedBox()),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: AuthButton(text: "End Consultation", color: Color(0xffDF0A0A), onTap: () async {
                print("====================== id is${widget.consultantId}");
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (_) {
                      return EndConsultations(
                        consultantId: widget.consultantId.toString(),
                        image: widget.image,
                        name: widget.name,
                      );
                        },
                      );
              }),
            ),
            UIHelper.verticalSpace(100.h),
          ],
        )
    ));
  }
}







class EndConsultations extends StatefulWidget {
  final String consultantId;
  final dynamic image;
  final dynamic name;

  const EndConsultations({
    super.key, required this.consultantId, this.image, this.name,
  });

  @override
  State<EndConsultations> createState() => _EndConsultationsState();
}

class _EndConsultationsState extends State<EndConsultations> {
  bool isOn = false;

  TextEditingController dateController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    bool isLoading = false;

    return Container(
      height: 470.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey[400],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('End Consultations', style: TextStyle(fontSize: 14)),
              ],
            ),
            UIHelper.verticalSpace(10.h),
            Container(
              height: 1,
              color: Color(0xffE7E7E7),
            ),
            UIHelper.verticalSpace(16.h),
            Text(
              "Follow up with patients?",
              style: TextFontStyle.urbanist10W600.copyWith(
                fontSize: 14, color: AppColor.c000000
              ),
            ),
            UIHelper.verticalSpace(12.h),
            Text(
              "If you enable this option. you will define a period in which the patient can send messages without generating a new appointment for him/her.",
              style: TextFontStyle.urbanist10W400.copyWith(
                  fontSize: 14, color: AppColor.c000000
              ),
            ),
            UIHelper.verticalSpace(16.h),
            CupertinoSwitch(
              value: isOn,
              onChanged: (value) {
                setState(() {
                  isOn = value;
                });
              },
              activeTrackColor: CupertinoColors.activeGreen, // iOS green color
              inactiveTrackColor: CupertinoColors.systemGrey,  // off state
            ),
            UIHelper.verticalSpace(24.h),
            isOn == true? CustomTextField(
              controller: dateController,
              read: true,
              rightIcon: AppIcons.calendarIcon,
              onRightTap: () async {
                FocusScope.of(context)
                    .requestFocus(FocusNode()); // Close keyboard if open

                DateTime? pickedDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(1970),
                  lastDate: DateTime(2100),
                );

                if (pickedDate != null) {
                  dateController.text =
                  "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                }
              },
              hintText: "DD/MM/YYY",
              fieldColor: Colors.transparent,
              borderColor: Color(0xffebebeb),
              height: 45.h,
            ) : SizedBox(),
            UIHelper.verticalSpace(16.h),
            Container(
              height: 1,
              color: Color(0xffE7E7E7),
            ),
            Expanded(child: SizedBox()),
            AuthButton(text: "End Consultations", color: Color(0xffDF0A0A), onTap: () async {

              setState(() {
                isLoading = true;
              });

              if(isLoading == true) { showDialog(
                context: context,
                barrierDismissible: false,
                builder: (_) => const LoadingDialog(
                  loadText: "End Consultation...",
                ),
              );
              }

              bool success = await endConsultationRxObj.consultationEnd(follow_up_date: dateController.text, id: widget.consultantId.toString());


              if (success) {
                setState(() {
                  isLoading = false;
                });
                Navigator.of(context, rootNavigator: true).pop();
                debugPrint('Consultation ended ✔');
                Navigator.of(context).pop();
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (_) {
                    return SubmitReview(
                      consultantId: widget.consultantId.toString(),
                      image: widget.image,
                      name: widget.name,
                    );
                  },
                );

              } else {
                setState(() {
                  isLoading = false;
                });
                Navigator.of(context, rootNavigator: true).pop();
                Navigator.of(context).pop();
                debugPrint(' Unsuccessful x');

              }


            }),
            UIHelper.verticalSpace(30.h)
          ],
        ),
      ),
    );
  }
}
