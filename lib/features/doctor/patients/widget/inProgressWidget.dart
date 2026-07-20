import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../assets_helper/app_colors.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_image.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../../../networks/api_acess.dart';
import '../model/patients_history_model.dart';

class InProgressWidget extends StatefulWidget {
  const InProgressWidget({super.key});

  @override
  State<InProgressWidget> createState() => _InProgressWidgetState();
}

class _InProgressWidgetState extends State<InProgressWidget> {

  @override
  void initState() {
    // TODO: implement initState
    getPatientHistoryRxObj.patientHistory();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<PatientsHistoryModel>(
        stream: getPatientHistoryRxObj.dataFetcher,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (!snapshot.hasData || snapshot.data?.data == null) {
            return const Center(child: Text('No data available.'));
          }

          if (snapshot.data!.data!.patientHistory == null ||
              snapshot.data!.data!.patientHistory!.inProgress!.isEmpty) {
            return const Center(child: Text('No patient history found.'));
          }

          final data = snapshot.data?.data;

          return Expanded(child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: data?.patientHistory?.inProgress?.length,
              itemBuilder: (context, index) {
                final value = data?.patientHistory?.inProgress?[index];
                final patient = value?.patient;
                final doctor = value?.doctorInfo;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 24),
                        child: Text(
                          value?.consultationDate.toString() ?? "",
                          style: TextFontStyle.urbanist10W500.copyWith(fontSize: 12.sp, color: AppColor.c000000),
                        ),
                      ),
                      UIHelper.verticalSpace(12.h),
                      GestureDetector(
                        onTap: () {
                          NavigationService.navigateToWithArgs(Routes.doctorMessageScreen,
                              {"id" :value?.id.toString() ,
                                "ageLocation" : "${patient?.age.toString()} | ${patient?.city.toString()}",
                                "rating" :  "4.5",
                                "image" : patient?.profilePhoto.toString(),
                                "name" : patient?.name.toString()
                              });
                        },
                        child: Container(
                          width: double.infinity,
                          color: AppColor.cFFFFFF,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              UIHelper.verticalSpace(16.h),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 24),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        ClipOval(
                                          child: Image.network(
                                            patient?.profilePhoto.toString() ?? "",
                                            height: 48.h,
                                            width: 48.w,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) {
                                              return Container(
                                                height: 48.h,
                                                width: 48.w,
                                                color: Colors.grey.shade200,
                                                child: Icon(
                                                  Icons.person,
                                                  size: 24.sp,
                                                  color: Colors.grey,
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                        UIHelper.horizontalSpace(12.w),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              patient?.name.toString() ?? "",
                                              style: TextFontStyle.urbanist10W500.copyWith(fontSize: 12.sp, color: AppColor.c000000),
                                            ),
                                            UIHelper.verticalSpace(4.h),
                                            Text(
                                              "${patient?.age.toString()}   |  ${patient?.city.toString()}",
                                              style: TextFontStyle.urbanist10W400.copyWith(fontSize: 10.sp, color: Color(0xff56555B)),
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                    Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Image.asset(AppImages.star, height: 12.h, width: 12.w,),
                                            UIHelper.horizontalSpace(6.w),
                                            Text(
                                              "4.5",
                                              style: TextFontStyle.urbanist10W600.copyWith(fontSize: 12.sp, color: Color(0xffFF9133)),
                                            ),
                                          ],
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),

                              UIHelper.verticalSpace(16.h),
                              Padding(padding: EdgeInsets.symmetric(horizontal: 24), child: Text(
                                "${value?.complaint}",
                                style: TextFontStyle.urbanist10W400.copyWith(fontSize: 10.sp, color: AppColor.c000000),
                              ),),
                              UIHelper.verticalSpace(16.h),
                              Container(
                                height: 40.h,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  border: Border(
                                    top: BorderSide(color: Color(0xffB396FC), width: 1),
                                    bottom: BorderSide(color: Color(0xffB396FC), width: 1),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(child: SizedBox(child: Center(child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 6),
                                      child: Text(doctor?.specialization.toString() ?? "", style: TextFontStyle.urbanist10W400.copyWith(
                                          fontSize: 10.sp, color: AppColor.c000000
                                      ),
                                      ),
                                    )))),
                                    Container(
                                      height: double.infinity,
                                      width: 1,
                                      color: Color(0xffB396FC),
                                    ),
                                    Expanded(child: SizedBox(child: Center(child: Text(doctor?.timeLeft.toString()?? "", style: TextFontStyle.urbanist10W600.copyWith(
                                        fontSize: 10.sp, color: AppColor.c000000
                                    ),
                                    )))),
                                    Container(
                                      height: double.infinity,
                                      width: 1,
                                      color: Color(0xffB396FC),
                                    ),
                                    Expanded(child: SizedBox(child: Center(child:
                                    Text(doctor?.amount.toString() ?? "", style: TextFontStyle.urbanist10W600.copyWith(
                                        fontSize: 10.sp, color: AppColor.c000000
                                    ),
                                    )
                                    ))),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                );
              }
          ));
        });
  }
}
