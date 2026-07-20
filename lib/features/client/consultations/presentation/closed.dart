import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_fonts.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import 'package:weslley_brito/features/client/consultations/model/patient_consultation_model.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';

import '../../../../common_widgets/loading_dialogue.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../networks/api_acess.dart';

class Closed extends StatefulWidget {
  const Closed({super.key});

  @override
  State<Closed> createState() => _ClosedState();
}

class _ClosedState extends State<Closed> {

  bool isLoading = false;

  @override
  void initState() {
    // TODO: implement initState
    getPatientConsultationApiRxObj.getPatientConsultations();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<PatientConsultationModel>(
      stream: getPatientConsultationApiRxObj.dataFetcher,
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

          final value = snapshot.data?.data?.closed?.length ?? 0;
          final closedList = snapshot.data?.data?.closed;


          return Container(
            child: value == 0? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text("You have 0 Consultations Closed", style: TextFontStyle.urbanist10W600.copyWith(fontSize: 16, color: AppColor.c000000)),
                  UIHelper.verticalSpace(32.h),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 24), child: GestureDetector(
                    onTap: () {

                    },
                    child: GestureDetector(
                      onTap: () {
                        NavigationService.navigateTo(
                            Routes.consultationChoseScreen);
                      },
                      child: Container(
                        height: 44.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            color: Color(0xfff3f2f7),
                            border: Border.all(width: 1, color: AppColor.c000000),
                            borderRadius: BorderRadius.circular(6)
                        ),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Start a Consultation", style: TextFontStyle.urbanist10W500.copyWith(fontSize: 14, color: AppColor.c000000)),
                              UIHelper.horizontalSpace(24.w),
                              Image.asset(AppImages.rightArrow, height: 24.h, width: 24.w,)
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),)

                ],
              ),
            ) : ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: value,
                itemBuilder: (context, index) {
                  final doctor = snapshot.data?.data?.closed?[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: GestureDetector(
                      onTap: () {
                        NavigationService.navigateToWithArgs(Routes.clientMessageScreen, {
                          "id" : doctor?.consultationId.toString(),
                          "name" : doctor?.doctorName.toString(),
                          "image" : doctor?.doctorImage.toString(),
                          "crm" : doctor?.crm.toString(),
                          "rating" : doctor?.rating.toString(),
                          "isClosed" : true
                        });
                      },
                      child: Container(
                        width: double.infinity,
                        color: AppColor.cFFFFFF,
                        child: Padding(padding: EdgeInsets.symmetric(horizontal: 24, vertical: 17), child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12.r),
                                  child: Image.network(
                                    "${closedList![index].doctorImage.toString()}",
                                    height: 48.h,
                                    width: 48.w,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        height: 48.h,
                                        width: 48.w,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12.r),
                                          color: Colors.grey.shade200,
                                        ),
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
                                    Text(closedList[index].doctorName.toString(), style: TextFontStyle.urbanist10W400.copyWith(fontSize: 18, color: AppColor.c000000),),
                                    Row(
                                      children: [
                                        Image.asset(AppImages.star, height: 12.h, width: 12.w,),
                                        Text("4.9", style: TextFontStyle.urbanist10W600.copyWith(fontSize: 12, color: Color(0xffFF9133))),
                                        UIHelper.horizontalSpace(12.w),
                                        Text("${closedList[index].crm.toString()}", style: TextFontStyle.urbanist10W400.copyWith(fontSize: 12, color: AppColor.c000000))
                                      ],
                                    )
                                  ],
                                )
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text("${closedList[index].consultationDate.toString()}", style: TextFontStyle.urbanist10W400.copyWith(fontSize: 10, color: AppColor.c000000)),
                                UIHelper.verticalSpace(5.h),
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

                                    bool success = await deleteConsultationApiRxObj.deleteClosedConsultation(
                                        id: "1"
                                    );

                                    setState(() {
                                      isLoading = false;
                                    });
                                    Navigator.of(context).pop();

                                    if (success) {
                                      getDoctorCouponRxObj.getDoctorCoupons();
                                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Deleted Successfully")));
                                      debugPrint('Delete ======== Success ✔');

                                    } else {
                                      debugPrint('Delete ======= Unsuccessful ❌');
                                    }

                                  },
                                    child: Image.asset(AppImages.delete, height: 16.h, width: 16.w,)
                                )
                              ],
                            )
                          ],
                        ),),
                      ),
                    ),
                  );
                }
            ),
          );
        }
      },
    );


  }
}
