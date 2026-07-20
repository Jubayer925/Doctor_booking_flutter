import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/constants/app_constants.dart';
import 'package:weslley_brito/helpers/di.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_icons.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../../../networks/api_acess.dart';
import '../../consultations/model/consultation_detail_model.dart';
import '../../consultations/widget/file_viewer.dart';

class MediHistory extends StatefulWidget {
  const MediHistory({super.key});

  @override
  State<MediHistory> createState() => _MediHistoryState();
}

class _MediHistoryState extends State<MediHistory> {

  @override
  void initState() {
    // TODO: implement initState
    availableConsultationDetailRxObj.getAvailableConsultationDetail(appData.read(kKeyMedicalHistoryReqId.toString()));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(child: Container(
      color: AppColor.cf7f7f7,
      child: Column(
        children: [
          UIHelper.verticalSpace(23.h),
          Expanded(
            child: Container(
              color: AppColor.cFFFFFF,
              child: Padding(
                padding: const EdgeInsets.only(top: 24),
                child: StreamBuilder<ConsultationDetailModel>(
                    stream: availableConsultationDetailRxObj.dataFetcher,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      }

                      if (!snapshot.hasData || snapshot.data?.data == null) {
                        return const Center(child: Text('No profile data available.'));
                      }

                      final data = snapshot.data?.data;
                      final patient = data?.patient;
                      final cId = data?.id.toString() ?? "";

                      return Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              UIHelper.verticalSpace(8.h),
                              ListView.builder(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  itemCount: patient?.medicalRecords?.length,
                                  itemBuilder: (context, index) {

                                    final prescription = patient?.medicalRecords?[index];
                                    return Padding(
                                      padding: const EdgeInsets.only(left: 24, right: 24, bottom: 16),
                                      child: Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                            color: Colors.transparent,
                                            border: Border.all(width: 1, color: Color(0xffe7e7e7)),
                                            borderRadius: BorderRadius.circular(4)
                                        ),
                                        child: Padding(padding: EdgeInsets.symmetric(horizontal: 13, vertical: 10),child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(prescription?.date.toString() ?? "", style: TextFontStyle.urbanist10W500.copyWith(
                                                fontSize: 12.sp, color: Color(0xff979CA8)
                                            ),),
                                            UIHelper.verticalSpace(8.h),
                                            Text(prescription?.type.toString() ?? "", style: TextFontStyle.urbanist10W500.copyWith(
                                                fontSize: 12.sp, color: AppColor.c000000
                                            ),),
                                            UIHelper.verticalSpace(8.h),
                                            Container(
                                              height: 36.h,
                                              width: double.infinity,
                                              color: Color(0xfff4f4f4),
                                              child: Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 7),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: Text(prescription?.fileUrl?.split('/').last ?? "",
                                                        maxLines: 1,
                                                        overflow: TextOverflow.ellipsis,
                                                        style: TextFontStyle.urbanist10W400.copyWith(
                                                            fontSize: 12.sp, color: AppColor.c000000
                                                        ),),
                                                    ),
                                                    Row(
                                                      children: [
                                                        GestureDetector(
                                                          onTap: () {
                                                            FilePreviewDialog.show(
                                                              context: context,
                                                              fileUrl: prescription?.fileUrl.toString() ?? "",
                                                              fileName: prescription?.type.toString()?? "",
                                                              dialogHeight: 0.8,
                                                            );
                                                          },
                                                          child: SvgPicture.asset(AppIcons.presscriptionIcon, height: 24.h, width: 24.w),
                                                        ),
                                                        UIHelper.horizontalSpace(24.w),
                                                        GestureDetector(
                                                          onTap: () {
                                                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Downloading...")));
                                                            FilePreviewDialog.downloadAndOpenPdf(
                                                                context,
                                                                prescription?.fileUrl.toString() ?? ""
                                                            );
                                                          },
                                                          child: SvgPicture.asset(AppIcons.downloadIcon, height: 24.h, width: 24.w),
                                                        ),
                                                      ],
                                                    )
                                                  ],
                                                ),
                                              ),
                                            )
                                          ],
                                        ),),
                                      ),
                                    );
                                  }
                              )
                            ],
                          ),
                        ),
                      );
                    }),
              ),
            ),
          )
        ],
      )
    ));
  }
}
