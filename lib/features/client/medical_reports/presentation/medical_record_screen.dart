import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/features/client/medical_reports/presentation/model/get_medical_reports_mode.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import 'package:weslley_brito/networks/api_acess.dart';

import '../../../../assets_helper/app_colors.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_image.dart';
import '../../../../common_widgets/loading_dialogue.dart';
import '../../../../helpers/ui_helpers.dart';

class MedicalRecordScreen extends StatefulWidget {
  const MedicalRecordScreen({super.key});

  @override
  State<MedicalRecordScreen> createState() => _MedicalRecordScreenState();
}

class _MedicalRecordScreenState extends State<MedicalRecordScreen> {

  bool isLoading = false;

  @override
  void initState() {
    // TODO: implement initState
    getMedicalReportsApiRxObj.getMedicalReports();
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
              Image.asset(AppImages.consultationAppbar, height: 170.h, width: double.infinity, fit: BoxFit.cover,),
              Positioned(
                bottom: 28, left: 24,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Your Medical Records", style: TextFontStyle.urbanist10W600.copyWith(fontSize: 16.sp, color: AppColor.cFFFFFF)),
                    UIHelper.verticalSpace(8.h),
                    Text("Manage your medical records", style: TextFontStyle.urbanist10W400.copyWith(fontSize: 14.sp, color: AppColor.cFFFFFF))
                  ],
                ),
              )
            ],
          ),
          UIHelper.verticalSpace(32.h),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [

                  StreamBuilder<GetMedicalReportsModel>(
                    stream: getMedicalReportsApiRxObj.dataFetcher,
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
                        return ListView.builder(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: snapshot.data?.data?.length,
                            itemBuilder: (context, index) {
                              final data = snapshot.data?.data?[index];
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: Container(
                                  width: double.infinity,
                                  color: AppColor.cFFFFFF,
                                  child: Padding(padding: EdgeInsets.symmetric(horizontal: 24, vertical: 17), child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          ClipRRect(
                                            child: Image.network(data?.profilePhoto.toString() ?? "", height: 48.h, width: 48.w,errorBuilder: (context, error, stackTrace) {
                                              return Image.asset(
                                                AppImages.placeHolder,
                                                height: 64.h,
                                                width: 64.w,
                                                fit: BoxFit.cover,
                                              );

                                            }, fit: BoxFit.cover,),
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          UIHelper.horizontalSpace(12.w),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(data?.name?? "", style: TextFontStyle.urbanist10W400.copyWith(fontSize: 18.sp, color: AppColor.c000000),),
                                              Row(
                                                children: [
                                                  Image.asset(AppImages.docIcon, height: 12.h, width: 9.w,),
                                                  UIHelper.horizontalSpace(8.w),
                                                  Text(data?.recordType?? "", style: TextFontStyle.urbanist10W400.copyWith(fontSize: 12.sp, color: AppColor.c000000))
                                                ],
                                              )
                                            ],
                                          )
                                        ],
                                      ),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          Text(data?.recordDate?? "", style: TextFontStyle.urbanist10W500.copyWith(fontSize: 12.sp, color: AppColor.c000000)),
                                          UIHelper.verticalSpace(5.h),
                                          Row(
                                            children: [
                                              GestureDetector(
                                                  child: Image.asset(AppImages.penEdit, height: 18.h, width: 18.w,),
                                                onTap: () {
                                                    NavigationService.navigateToWithArgs
                                                      (Routes.editRecordScreen,
                                                        {
                                                          'paramsId' : data?.id,
                                                          'image' : data?.profilePhoto.toString(),
                                                          'date' : data?.recordDate.toString(),
                                                          'recordType' : data?.recordDate.toString(),
                                                          'personName' : data?.name.toString(),
                                                          'filePath' : data?.filePath.toString()
                                                        });
                                                },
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

                                                  bool success = await deleteRecordApiRxObj.deleteMedicalRecord(
                                                      id: data?.id
                                                  );

                                                  setState(() {
                                                    isLoading = false;
                                                  });
                                                  Navigator.of(context).pop();

                                                  if (success) {
                                                    getMedicalReportsApiRxObj.getMedicalReports();
                                                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Deleted Successfully")));
                                                    debugPrint('Delete ======== Success ✔');

                                                  } else {
                                                    debugPrint('Delete ======= Unsuccessful ❌');
                                                  }

                                                },
                                                  child: Image.asset(AppImages.delete, height: 18.h, width: 18.w,))
                                            ],
                                          )
                                        ],
                                      )
                                    ],
                                  ),),
                                ),
                              );
                            }
                        );
                      }
                    },
                  ),

                  UIHelper.verticalSpace(45.h),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: AuthButton(
                        text: "Add Medical Record",
                        isButton: true,
                        icon: AppImages.whitePlus,
                        onTap: () {
                          NavigationService.navigateTo(Routes.addRecordScreen);
                    }
                    ),
                  ),
                  UIHelper.verticalSpace(45.h),
                ],
              ),
            ),
          )

        ],
      ),
    );
  }
}
