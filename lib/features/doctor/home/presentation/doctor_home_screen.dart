// DoctorHomeScreen.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/features/doctor/home/model/verification_status_model.dart';
import 'package:weslley_brito/features/doctor/home/widget/approved_container.dart';
import 'package:weslley_brito/features/doctor/home/widget/doctorAppbar.dart';
import 'package:weslley_brito/features/doctor/home/widget/pending_container.dart';
import 'package:weslley_brito/features/doctor/home/widget/unverified_container.dart';
import 'package:weslley_brito/networks/api_acess.dart';

import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';

class DoctorHomeScreen extends StatefulWidget {
  const DoctorHomeScreen({super.key});

  @override
  State<DoctorHomeScreen> createState() => _DoctorHomeScreenState();
}

class _DoctorHomeScreenState extends State<DoctorHomeScreen> {
  @override
  void initState() {
    super.initState();
    getVerificationStatusApiRxObj.getVerificationStatus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: StreamBuilder<VerificationStatusModel>(
        stream: getVerificationStatusApiRxObj.dataFetcher,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          if (!snapshot.hasData || snapshot.data?.data == null) {
            return const Center(child: Text("No profile data available."));
          }

          final userData = snapshot.data!.data!;
          final name = userData.userName ?? '';
          final image = userData.profilePicture ?? '';
          final status = userData.verificationStatus ?? '';

          return Column(
            children: [
              // pass latest isOnline from API to AppBar
              Doctorappbar(
                isOnline: userData.isOnline ?? false,
                name: name,
                avatar: image,
              ),

              UIHelper.verticalSpace(26.h),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      if (status == "Verified") ...[
                        const ApprovedContainer(),
                      ] else if (status == "Pending") ...[
                        GestureDetector(
                          onTap: () {
                            NavigationService.navigateTo(Routes.pendingMedicalNumber);
                          },
                          child: const PendingContainer(),
                        ),
                      ] else ...[
                        GestureDetector(
                          onTap: () {
                            NavigationService.navigateTo(Routes.pendingMedicalNumber);
                          },
                          child: UnverifiedContainer(
                            pending: userData.pending ?? [],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
