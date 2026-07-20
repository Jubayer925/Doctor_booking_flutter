
import 'package:flutter/material.dart';
import 'package:weslley_brito/features/auth/presentation/login_screen.dart';
import 'package:weslley_brito/features/client/client_bottom_nav.dart';
import 'package:weslley_brito/features/client/create_profile/presentation/create_profile1_screen.dart';
import 'package:weslley_brito/features/doctor/create_profile/presentation/doctor_profile1_screen.dart';
import 'package:weslley_brito/features/doctor/doctor_bottom_nav.dart';
import 'package:weslley_brito/helpers/post_login.dart';
import 'package:weslley_brito/welcome_screen.dart';

import 'constants/app_constants.dart';

import 'features/onboarding_screen.dart';
import 'helpers/di.dart';
import 'helpers/helper_methods.dart';
import 'networks/dio/dio.dart';



final class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  bool _isLoading = true;
  bool isFirstTime = false;

  @override
  void initState() {
    loadInitialData();

    super.initState();
  }

  loadInitialData() async {
    //AutoAppUpdateUtil.instance.checkAppUpdate();
    await setInitValue();

    if (appData.read(kKeyIsLoggedIn)) {
      String token = appData.read(kKeyAccessToken);
      DioSingleton.instance.update(token);
      performPostLoginActions();
    } else {
      //  NotificationService().cancelAllNotifications();
    }
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const WelcomeScreen();
    } else {
      return appData.read(kKeyIsLoggedIn)
          ? appData.read(kKeyIsPatient)
          ? appData.read(kKeyProfileCreate) ?ClientBottomNav() : CreateProfile1Screen()
          : appData.read(kKeyProfileCreate) ? DoctorBottomNav() : DoctorCreateProfile1Screen()
          : appData.read(kKeyfirstTime)
          ? OnboardingScreen() : LoginScreen();
    }
    /* return TimeAppointmentScreen();

              ? HomeScreen()
              : HomeScreen();
    }
    */
  }
}
