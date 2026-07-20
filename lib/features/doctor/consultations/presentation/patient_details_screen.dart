import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_fonts.dart';
import 'package:weslley_brito/assets_helper/app_icons.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/features/doctor/consultations/model/consultation_detail_model.dart';
import 'package:weslley_brito/features/doctor/consultations/widget/file_viewer.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import 'package:weslley_brito/helpers/toast.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import 'package:weslley_brito/networks/api_acess.dart';

import '../../../../common_widgets/loading_dialogue.dart';
import '../widget/clients.dart';

class PatientsDetailSheetScreen extends StatefulWidget {
  final dynamic id;
  final dynamic name;
  final dynamic image;
  final dynamic ageLocation;
  final dynamic rating;
  const PatientsDetailSheetScreen({super.key, required this.id,required this.name,required this.image,required this.ageLocation,required this.rating});

  @override
  State<PatientsDetailSheetScreen> createState() => _PatientsDetailSheetScreenState();
}

class _PatientsDetailSheetScreenState extends State<PatientsDetailSheetScreen> {

  @override
  void initState() {
    // TODO: implement initState
    availableConsultationDetailRxObj.getAvailableConsultationDetail(widget.id);
    super.initState();
  }

  var ageLocation;
  var image;
  var rating;

  @override
  Widget build(BuildContext context) {

    bool isLoading = false;
    var cId = "";

    return Stack(
      children: [
        DraggableScrollableSheet(
          expand: true,
          initialChildSize: 1.0,
          maxChildSize: 1.0,
          minChildSize: 0.25,
          builder: (context, scrollController) {
            return Column(
              children: [
                // Default drag indicator (optional visual)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),

                StreamBuilder<ConsultationDetailModel>(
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
                      cId = data?.id.toString() ?? "";

                      return Expanded(
                        child: SingleChildScrollView(
                          controller: scrollController,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Clients(
                                name: patient?.name?.toString() ?? "",
                                ageLocation: "${patient?.age.toString() ?? ""}   |  Rio De Janeiro",
                                description: data?.complaint.toString() ?? "",
                                specialty: data?.specialization.toString() ?? "",
                                status: data?.timeLeft.toString() ?? "",
                                price: "R\$${data?.amount}",
                                rating: "4.5",
                                avatarImage: patient?.profilePicture.toString() ?? "",
                              ),
                              UIHelper.verticalSpace(16.h),
                              Container(
                                height: 1,
                                width: double.infinity,
                                color: Color(0xffE7E7E7),
                              ),
                              UIHelper.verticalSpace(16.h),
                              Row(
                                children: [
                                  UIHelper.horizontalSpace(24.w),
                                  Text("Patients Medical History", style: TextFontStyle.urbanist10W500.copyWith(
                                      fontSize: 12.sp, color: AppColor.c000000
                                  ),)
                                ],
                              ),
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

              ],
            );
          },
        ),
        Positioned(
          left:0,
          bottom: 0,
          right:0,
          child: Container
          (
          height: 100.h,
          width: double.infinity,
          color: AppColor.cFFFFFF,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Center(
              child: AuthButton(text: "Start Consultation", onTap: () async {

                if(cId == "") {
                  ToastUtil.showShortToast("Try again later");
                  return;
                }

                setState(() {
                  isLoading = true;
                });

                if(isLoading) {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) =>
                    const LoadingDialog(loadText: "Accepting..."),
                  );
                }

                bool success = await acceptConsultationRxObj.acceptConsultation(cId.toString());

                setState(() {
                  isLoading = false;
                });

                Navigator.pop(context);

                if (success) {
                  NavigationService.navigateToWithArgs(Routes.doctorMessageScreen,
                      {"id" : widget.id ,
                        "ageLocation" : widget.ageLocation,
                        "rating" :  widget.rating,
                        "image" : widget.image,
                        "name" : widget.name
                      });
                  debugPrint(' ======== Success ✔');
                } else {
                  debugPrint(' ======= Unsuccessful ❌');
                }

              }),
            ),
          ),
        ),
        )
      ],
    );
  }
}
