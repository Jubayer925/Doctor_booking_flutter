import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:weslley_brito/assets_helper/app_icons.dart';
import 'package:weslley_brito/features/doctor/patients/presentation/patients_screen.dart';
import 'package:weslley_brito/features/doctor/profile/presentation/doctor_profile_screen.dart';
import 'package:weslley_brito/features/doctor/wallet/presentation/wallet_screen.dart';
import '../../assets_helper/app_colors.dart';
import '../../assets_helper/app_fonts.dart';
import 'consultations/presentation/doctor_consultations_screen.dart';
import 'home/presentation/doctor_home_screen.dart';

class DoctorBottomNav extends StatefulWidget {
  const DoctorBottomNav({super.key});

  @override
  State<DoctorBottomNav> createState() => _DoctorBottomNavState();
}

class _DoctorBottomNavState extends State<DoctorBottomNav> {
  int selectedIndex = 0;

  final List<Widget> pages = [
    const DoctorHomeScreen(),
    const PatientsScreen(),
    const DoctorConsultationScreen(),
    const WalletScreen(),
    const DoctorProfileScreen(),
  ];

  void _onTabTap(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  BottomNavigationBarItem _buildNavItem({
    required String icon,
    required String activeIcon,
    required String label,
  }) {
    return BottomNavigationBarItem(
      icon: Padding(
        padding: const EdgeInsets.only(top: 6),
        child: SvgPicture.asset(
          icon,
          height: 18.h,
          width: 18.w,
          color: AppColor.c979CA8,
        ),
      ),
      activeIcon: Padding(
        padding: const EdgeInsets.only(top: 6),
        child: SvgPicture.asset(
          activeIcon,
          height: 18.h,
          width: 18.w,
          color: AppColor.c9735FE,
        ),
      ),
      label: label,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Only builds the currently selected page
      body: pages[selectedIndex],
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColor.cFFFFFF,
          currentIndex: selectedIndex,
          onTap: _onTabTap,
          selectedFontSize: 10.sp,
          unselectedFontSize: 10.sp,
          //selectedItemColor: AppColor.c9735FE,
          unselectedItemColor: AppColor.c666666,
          selectedLabelStyle: TextFontStyle.urbanist10W400.copyWith(
            fontSize: 10.sp,
            fontWeight: FontWeight.w600,
            color: AppColor.c9735FE,
          ),
          unselectedLabelStyle: TextFontStyle.urbanist10W400.copyWith(
            fontSize: 10.sp,
            color: AppColor.c666666,
          ),
          items: [
            _buildNavItem(
              icon: AppIcons.rawHome,
              activeIcon: AppIcons.fillHome,
              label: "Home",
            ),
            _buildNavItem(
              icon: AppIcons.rawPatient,
              activeIcon: AppIcons.fillPatient,
              label: "Patients",
            ),
            _buildNavItem(
              icon: AppIcons.rawConsultation,
              activeIcon: AppIcons.fillConsultation,
              label: "Consultations",
            ),
            _buildNavItem(
              icon: AppIcons.rawWallet,
              activeIcon: AppIcons.fillWallet,
              label: "Wallet",
            ),
            _buildNavItem(
              icon: AppIcons.profile,
              activeIcon: AppIcons.profileFill,
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}
