import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_icons.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import 'package:weslley_brito/features/doctor/consultations/model/available_consultation_model.dart';
import 'package:weslley_brito/features/doctor/consultations/presentation/patient_details_screen.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import 'package:weslley_brito/networks/api_acess.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../common_widgets/loading_dialogue.dart';
import '../widget/clients.dart';
import 'filter_bottom_sheet.dart';

class DoctorConsultationScreen extends StatefulWidget {
  const DoctorConsultationScreen({super.key});

  @override
  State<DoctorConsultationScreen> createState() => _DoctorConsultationScreenState();
}

class _DoctorConsultationScreenState extends State<DoctorConsultationScreen> {
  String? selectedSpecialization;
  String? selectedPriceRange = "all";

  @override
  void initState() {
    super.initState();
    availableConsultationRxObj.getAvailableConsultation();
  }

  // A helper function to filter the data based on selected criteria
  List<Datum> _getFilteredConsultations(List<Datum> allData) {
    List<Datum> filteredData = allData;

    // Filter by specialization
    if (selectedSpecialization != null && selectedSpecialization != 'All') {
      filteredData = filteredData.where((consultation) {
        return consultation.doctorInfo?.specialization == selectedSpecialization;
      }).toList();
    }

    // Filter by price range
    if (selectedPriceRange != null) {
      filteredData = filteredData.where((consultation) {
        final amountString = consultation.doctorInfo?.amount;
        if (amountString == null) return false;

        // Correctly parse the amount string by removing non-numeric characters
        final cleanAmount = amountString.replaceAll(RegExp(r'[^0-9.]'), '');
        final price = num.tryParse(cleanAmount);
        if (price == null) return false;

        switch (selectedPriceRange) {
          case 'all':
            return true;
          case 'under50':
            return price < 55;
          case 'under100':
            return price >= 55 && price < 105;
          case 'plus100':
            return price >= 105;
          default:
            return true;
        }
      }).toList();
    }

    return filteredData;
  }

  void _clearFilters() {
    setState(() {
      selectedSpecialization = null;
      selectedPriceRange = "all";
      // The StreamBuilder will automatically re-filter with the new state
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: Column(
        children: [
          Stack(
            children: [
              Image.asset(AppImages.walletAppBar, height: 132.h, width: double.infinity, fit: BoxFit.cover),
              Positioned(
                child: StreamBuilder<AvailableConsultationModel>(
                    stream: availableConsultationRxObj.dataFetcher,
                    builder: (context, snapshot) {
                      final total = snapshot.data?.data != null ? _getFilteredConsultations(snapshot.data!.data!).length : 0;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Available Consultation",
                            style: TextFontStyle.urbanist10W600.copyWith(fontSize: 16.sp, color: AppColor.cFFFFFF),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "$total Available",
                                style: TextFontStyle.urbanist10W400.copyWith(fontSize: 12.sp, color: AppColor.cFFFFFF),
                              ),
                              GestureDetector(
                                onTap:  () async {
                                  showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (_) => const LoadingDialog(loadText: "Reloading..."),
                                  );

                                  await availableConsultationRxObj.getAvailableConsultation();

                                  Navigator.of(context, rootNavigator: true).pop();
                                }, //_clearFilters,

                                  child: SvgPicture.asset(AppIcons.refresh, height: 24.h, width: 24.w)
                              ),
                            ],
                          ),
                        ],
                      );
                    }
                ),
                left: 24,
                right: 24,
                bottom: 23,
              ),
            ],
          ),
          UIHelper.verticalSpace(12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              GestureDetector(
                child: Image.asset(
                  AppImages.filter,
                  height: 32.h,
                  width: 78.w,
                  fit: BoxFit.cover,
                ),
                onTap: () async {
                  final Map<String, dynamic>? result = await showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (_) => FilterModal(
                      selectedSpecialization: selectedSpecialization,
                      selectedPriceRange: selectedPriceRange,
                    ),
                  );
                  if (result != null) {
                    setState(() {
                      selectedSpecialization = result['specialization'];
                      selectedPriceRange = result['priceRange'];
                    });
                  }
                },
              ),
              UIHelper.horizontalSpace(24.w),
            ],
          ),
          UIHelper.verticalSpace(12.h),
          Expanded(
            child: StreamBuilder<AvailableConsultationModel>(
              stream: availableConsultationRxObj.dataFetcher,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }

                if (!snapshot.hasData || snapshot.data?.data == null || snapshot.data!.data!.isEmpty) {
                  return const Center(child: Text('No consultations available.'));
                }

                final filteredData = _getFilteredConsultations(snapshot.data!.data!);

                if (filteredData.isEmpty) {
                  return const Center(child: Text('No consultations matching your filters.'));
                }

                return ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: filteredData.length,
                  itemBuilder: (context, index) {
                    final value = filteredData[index];
                    return GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: AppColor.cFFFFFF,
                          builder: (context) => PatientsDetailSheetScreen(
                              id: value.id,
                              name: value.patient?.name ?? "",
                              image: value.patient?.profilePhoto ?? "",
                              ageLocation: "${value.patient?.age ?? ""}   |  ${value.patient?.location ?? ""}",
                              rating: "4.0"
                          ),
                        );
                      },
                      child: Clients(
                        name: value.patient?.name ?? "",
                        ageLocation: "${value.patient?.age ?? ""}   |  ${value.patient?.location ?? ""}",
                        description: value.complaint ?? "",
                        specialty: value.doctorInfo?.specialization ?? "",
                        status: value.doctorInfo?.timeLeft ?? "",
                        price: value.doctorInfo?.amount ?? "",
                        rating: "4.0",
                        avatarImage: value.patient?.profilePhoto ?? "",
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

