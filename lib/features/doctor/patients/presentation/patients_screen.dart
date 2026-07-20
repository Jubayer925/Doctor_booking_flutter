import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_icons.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import 'package:weslley_brito/features/doctor/patients/widget/completed_widget.dart';
import 'package:weslley_brito/features/doctor/patients/widget/inProgressWidget.dart';
import 'package:weslley_brito/features/doctor/patients/widget/monitoring_widget.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';

import '../../../../assets_helper/app_fonts.dart';
import '../../../../common_widgets/loading_dialogue.dart';
import '../../../../networks/api_acess.dart';
import '../model/patients_history_model.dart';

class PatientsScreen extends StatefulWidget {
  const PatientsScreen({super.key});

  @override
  State<PatientsScreen> createState() => _PatientsScreenState();
}

class _PatientsScreenState extends State<PatientsScreen> {

  var selected = 'progress';

  @override
  void initState() {
    // TODO: implement initState
    getPatientHistoryRxObj.patientHistory();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: Column(
        children: [
          Stack(
            children: [
              Image.asset(AppImages.walletAppBar, height: 132.h, width: double.infinity,fit: BoxFit.cover,),
              Positioned(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Your Patient History",
                    style: TextFontStyle.urbanist10W600.copyWith(fontSize: 16.sp, color: AppColor.cFFFFFF),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                  StreamBuilder<PatientsHistoryModel>(
                  stream: getPatientHistoryRxObj.dataFetcher,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState
                            .waiting) {
                          return const Center(
                              child: Text("0")
                          );
                        }

                        if (snapshot.hasError) {
                          return Center(
                              child: Text('Error: ${snapshot.error}'));
                        }

                        if (!snapshot.hasData || snapshot.data?.data == null) {
                          return const Center(
                              child: Text('No  data available.'));
                        }
                        if (snapshot.data!.data!.patientHistory == null ||
                            snapshot.data!.data!.patientHistory!.inProgress!.isEmpty) {
                          return const Center(
                              child: Text('No patient history found.'));
                        }

                        final value = snapshot.data?.data;
                        return Text(
                          "${value?.patientHistory?.inProgress?.length} Available in Progress",
                          style: TextFontStyle.urbanist10W400.copyWith(fontSize: 12.sp, color: AppColor.cFFFFFF),
                        );
                      }),
                      GestureDetector(
                          onTap: () async {
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (_) => const LoadingDialog(loadText: "Reloading..."),
                            );

                              await getPatientHistoryRxObj.patientHistory();


                            if (mounted) Navigator.of(context, rootNavigator: true).pop();
                          },
                          child: SvgPicture.asset(AppIcons.refresh, height: 24.h, width: 24.w,))
                    ],
                  )
                ],
              ), left: 24, right: 24, bottom: 23,)
            ],
          ),

          UIHelper.verticalSpace(12.h),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Container(
              height: 46.h,
              width: double.infinity,
              color: Color(0xfff0eef8),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selected = "progress";
                        });
                      },
                      child: SizedBox(
                          child: Center(
                            child: selected == "progress"?
                            Image.asset(AppImages.inProgress,height: 32, )
                                : Text("In Progress", style: TextFontStyle.urbanist10W500.copyWith(fontSize: 14, color: AppColor.c9735FE),),
                          )
                      ),
                    )),
                    Expanded(child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selected = "monitoring";
                        });
                      },
                      child: SizedBox(
                          child: Center(
                            child: selected == "monitoring"?
                            Image.asset(AppImages.monitoring,height: 32, )
                                : Text("Monitoring", style: TextFontStyle.urbanist10W500.copyWith(fontSize: 14, color: AppColor.c9735FE),),
                          )
                      ),
                    )),
                    Expanded(child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selected = "complete";
                        });
                      },
                      child: SizedBox(
                          child: Center(
                            child: selected == "complete"?
                            Image.asset(AppImages.patientsComplete,height: 32, )
                                : Text("Completed", style: TextFontStyle.urbanist10W500.copyWith(fontSize: 14, color: AppColor.c9735FE),),
                          )
                      ),
                    ))
                  ],
                ),
              ),
            ),
          ),

          UIHelper.verticalSpace(12.h),

           selected == "progress" ?  InProgressWidget() : selected == "monitoring" ? MonitoringWidget() : CompletedWidget()
        ],
      ),
    );
  }
}
