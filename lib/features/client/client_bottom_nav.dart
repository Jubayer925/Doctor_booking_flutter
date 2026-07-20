import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:weslley_brito/assets_helper/app_icons.dart';
import 'package:weslley_brito/features/client/profile/presentation/profile_screen.dart';

import '../../assets_helper/app_colors.dart';
import '../../assets_helper/app_fonts.dart';
import 'consultations/presentation/consultations.dart';
import 'home/presentation/client_home_screen.dart';
import 'medical_reports/presentation/medical_record_screen.dart';

class ClientBottomNav extends StatefulWidget {
  const ClientBottomNav({super.key});

  @override
  State<ClientBottomNav> createState() => _ClientBottomNavState();
}

class _ClientBottomNavState extends State<ClientBottomNav> {
  int selectedIndex = 0;

  final List<Widget> pages = [
    const ClientHomeScreen(),
    const Consultations(),
    const MedicalRecordScreen(),
    const ProfileScreen(),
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
          selectedItemColor: AppColor.c9735FE,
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
              icon: AppIcons.home,
              activeIcon: AppIcons.homeFill,
              label: "Home",
            ),
            _buildNavItem(
              icon: AppIcons.consultations,
              activeIcon: AppIcons.consultationFill,
              label: "Consultations",
            ),
            _buildNavItem(
              icon: AppIcons.records,
              activeIcon: AppIcons.recordFill,
              label: "Medical Records",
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
