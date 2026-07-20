import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:weslley_brito/features/client/chat/presentation/client_chat.dart';
import 'package:weslley_brito/features/client/notifications/presentation/notification.dart';
import 'package:weslley_brito/features/doctor/pending_info/presentation/pending_financial_screen.dart';
import '../features/auth/presentation/forgot_pass/presentation/forgot_otp_screen.dart';
import '../features/auth/presentation/forgot_pass/presentation/forgot_pass_screen.dart';
import '../features/auth/presentation/forgot_pass/presentation/reset_password_screen.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/auth/presentation/otp_screen.dart';
import '../features/auth/presentation/sign_up_screen.dart';
import '../features/client/client_bottom_nav.dart';
import '../features/client/create_profile/presentation/create_profile1_screen.dart';
import '../features/client/create_profile/presentation/create_profile2_screen.dart';
import '../features/client/create_profile/presentation/create_profile3_screen.dart';
import '../features/client/home/presentation/client_add_family_screen.dart';
import '../features/client/home/presentation/edit_family_screen.dart';
import '../features/client/home/presentation/manage_profile_screen.dart';
import '../features/client/medical_reports/presentation/add_record_screen.dart';
import '../features/client/medical_reports/presentation/edit_record_screen.dart';
import '../features/client/profile/presentation/contact_us_screen.dart';
import '../features/client/profile/presentation/edit_profile_screen.dart';
import '../features/client/profile/presentation/faqs_screen.dart';
import '../features/client/profile/presentation/manage_family_screen.dart';
import '../features/client/profile/presentation/profile_details_screen.dart';
import '../features/client/start_consultations/presentation/chose_doctor_screen.dart';
import '../features/client/start_consultations/presentation/consultation_chose_screen.dart';
import '../features/client/start_consultations/presentation/pain_lavel_screen.dart';
import '../features/client/start_consultations/presentation/pay_consultation_screen.dart';
import '../features/client/start_consultations/presentation/search_consultant_screen.dart';
import '../features/doctor/create_profile/presentation/doctor_profile1_screen.dart';
import '../features/doctor/create_profile/presentation/doctor_profile2_screen.dart';
import '../features/doctor/create_profile/presentation/doctor_profile3_screen.dart';
import '../features/doctor/doctor_bottom_nav.dart';
import '../features/doctor/doctor_chat/presentation/message_screen.dart';
import '../features/doctor/notification/presentation/doctor_notification_screen.dart';
import '../features/doctor/notification/presentation/notification_details_screen.dart';
import '../features/doctor/pending_info/presentation/add_video_screen.dart';
import '../features/doctor/pending_info/presentation/pending_medical_number.dart';
import '../features/doctor/pending_info/presentation/pending_personalData1.dart';
import '../features/doctor/pending_info/presentation/pending_personal_data2.dart';
import '../features/doctor/pending_info/presentation/pending_specialization.dart';
import '../features/doctor/profile/presentation/coupon_code_screen.dart';
import '../features/doctor/profile/presentation/doctor_edit_profile_screen.dart';
import '../features/doctor/profile/presentation/doctor_profile_details_screen.dart';
import '../features/doctor/profile/presentation/financial_edit_screen.dart';
import '../features/doctor/profile/presentation/financial_info_screen.dart';
import '../features/doctor/profile/presentation/medi_info_edit.dart';
import '../features/doctor/profile/presentation/medical_information_screen.dart';
import '../features/doctor/wallet/presentation/withdraw_details_screen.dart';

final class Routes {
  static final Routes _routes = Routes._internal();
  Routes._internal();
  static Routes get instance => _routes;

  // ################## Auth User ##################
  static const String loginScreen = '/loginScreen';
  static const String signUpScreen = '/signUpScreen';
  static const String otpScreen = '/otpScreen';
  static const String forgotPassScreen = '/forgotPassScreen';
  static const String forgotOtpScreen = '/forgotOtpScreen';
  static const String resetPassScreen = '/resetPassScreen';

// ################## Client ##################
  static const String createProfile1Screen = '/createProfile1Screen';
  static const String createProfile2Screen = '/createProfile2Screen';
  static const String createProfile3Screen = '/createProfile3Screen';
  static const String clientBottomNav = '/clientBottomNav';
  static const String clientNotification = '/clientNotification';
  static const String manageProfileScreen = '/manageProfileScreen';
  static const String clientAddFamilyScreen = '/clientAddFamilyScreen';
  static const String consultationChoseScreen = '/consultationChoseScreen';
  static const String painLevelScreen = '/painLevelScreen';
  static const String searchConsultantScreen = '/searchConsultantScreen';
  static const String addRecordScreen = '/addRecordScreen';
  static const String manageFamilyScreen = '/manageFamilyScreen';
  static const String contactUsScreen = '/contactUsScreen';
  static const String faqScreen = '/faqScreen';
  static const String clientMessageScreen = '/clientMessageScreen';
  static const String profileDetailsScreen = '/profileDetailsScreen';
  static const String editProfileScreen = '/editProfileScreen';
  static const String editRecordScreen = '/editRecordScreen';
  static const String clientEditFamilyScreen = '/clientEditFamilyScreen';
  static const String payConsultationScreen = '/payConsultationScreen';

  // ################## Doctor ##################
  static const String doctorCreateProfile1Screen =
      '/doctorCreateProfile1Screen';
  static const String doctorCreateProfile2Screen =
      '/doctorCreateProfile2Screen';
  static const String doctorCreateProfile3Screen =
      '/doctorCreateProfile3Screen';
  static const String doctorBottomNav = '/doctorBottomNav';
  static const String doctorNotification = '/doctorNotification';
  static const String doctorProfileDetailsScreen =
      '/doctorProfileDetailsScreen';
  static const String doctorEditProfileScreen = '/doctorEditProfileScreen';
  static const String pendingMedicalNumber = '/pendingMedicalNumber';
  static const String doctorMessageScreen = '/doctorMessageScreen';
  static const String pendingSpecialization = '/pendingSpecialization';
  static const String pendingPersonalData1 = '/pendingPersonalData1';
  static const String pendingPersonalData2 = '/pendingPersonalData2';
  static const String addVideoScreen = '/addVideoScreen';
  static const String medicalInformationScreen = '/medicalInformationScreen';
  static const String mediInfoEditScreen = '/mediInfoEditScreen';
  static const String couponCode = '/couponCode';
  static const String notificationDetailsScreen = '/notificationDetailsScreen';
  static const String financialInfoScreen = '/financialInfoScreen';
  static const String financialInfoEditScreen = '/financialInfoEditScreen';
  static const String pendingFinancialScreen = '/pendingFinancialScreen';
  static const String choseDoctorScreen = '/choseDoctorScreen';
  static const String withdrawDetailsScreen = '/withdrawDetailsScreen';
}

final class RouteGenerator {
  static final RouteGenerator _routeGenerator = RouteGenerator._internal();
  RouteGenerator._internal();
  static RouteGenerator get instance => _routeGenerator;

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // case Routes.logInUserScreen:
      //   return Platform.isAndroid
      //       ? _FadedTransitionRoute(
      //           widget: LoginUserScreen(), settings: settings)
      //       : CupertinoPageRoute(builder: (context) => LoginUserScreen());

      /// ========================= Auth =============== ///
      case Routes.loginScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: LoginScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => LoginScreen());

      case Routes.signUpScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: SignUpScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => SignUpScreen());

      case Routes.forgotPassScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ForgotPassScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => ForgotPassScreen());

      case Routes.otpScreen:
        final argm = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ScreenTitle(
                    widget: OtpScreen(
                  email: argm["email"],
                      role: argm["role"],
                )),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => OtpScreen(
                      email: argm["email"],
                  role: argm["role"],
                    ));

      case Routes.resetPassScreen:
        final argm = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ScreenTitle(
                    widget: ResetPassScreen(
                  email: argm["email"],
                  resetToken: argm["resetToken"],
                )),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => ResetPassScreen(
                      email: argm["email"],
                      resetToken: argm["resetToken"],
                    ));

      case Routes.forgotOtpScreen:
        final argm = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ScreenTitle(
                    widget: ForgotOtpScreen(
                  email: argm["email"],
                )),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => ForgotOtpScreen(
                      email: argm["email"],
                    ));

      /// ========================= client =============== ///

      case Routes.createProfile1Screen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: CreateProfile1Screen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => CreateProfile1Screen());

      case Routes.createProfile2Screen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: CreateProfile2Screen(
                  cpf: args['cpf'],
                  dateOfBirth: args['dateOfBirth'],
                  gender: args['gender'],
                  motherName: args['motherName'],
                ), settings: settings)
            : CupertinoPageRoute(builder: (context) => CreateProfile2Screen(
          cpf: args['cpf'],
          dateOfBirth: args['dateOfBirth'],
          gender: args['gender'],
          motherName: args['motherName'],

        ));

      case Routes.createProfile3Screen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: CreateProfile3Screen(
                  cpf: args['cpf'],
                  dateOfBirth: args['dateOfBirth'],
                  gender: args['gender'],
                  motherName: args['motherName'],
                  complement: args['complement'],
                  city: args['city'],
                  houseNumber: args['houseNumber'],
                  neighborhood: args['neighborhood'],
                  road: args['road'],
                  state: args['state'],
                  zipcode: args['zipcode'],
                ), settings: settings)
            : CupertinoPageRoute(builder: (context) => CreateProfile3Screen(
          cpf: args['cpf'],
          dateOfBirth: args['dateOfBirth'],
          gender: args['gender'],
          motherName: args['motherName'],
          complement: args['complement'],
          city: args['city'],
          houseNumber: args['houseNumber'],
          neighborhood: args['neighborhood'],
          road: args['road'],
          state: args['state'],
          zipcode: args['zipcode'],
        ));

      case Routes.clientBottomNav:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ClientBottomNav(), settings: settings)
            : CupertinoPageRoute(builder: (context) => ClientBottomNav());

      case Routes.clientNotification:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ClientNotification(), settings: settings)
            : CupertinoPageRoute(builder: (context) => ClientNotification());

      case Routes.manageProfileScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ManageProfileScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => ManageProfileScreen());

      case Routes.clientAddFamilyScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ClientAddFamilyScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => ClientAddFamilyScreen());

      case Routes.consultationChoseScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ConsultationChoseScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => ConsultationChoseScreen());

      case Routes.painLevelScreen:
        final argm = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
            widget: ScreenTitle(
                widget: PainLevelScreen(
                  mainAccount: argm["mainAccount"],
                  id: argm["id"],
                )),
            settings: settings)
            : CupertinoPageRoute(
            builder: (context) => PainLevelScreen(
              mainAccount: argm["mainAccount"],
              id: argm["id"],
            ));

      case Routes.clientMessageScreen:
        final argm = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
            widget: ScreenTitle(
                widget: ClientMessageScreen(
                  isClosed: argm['isClosed'],
                  id: argm["id"],
                  name: argm["name"],
                  crm: argm["crm"],
                  rating: argm["rating"],
                  image: argm["image"],
                )),
            settings: settings)
            : CupertinoPageRoute(
            builder: (context) => ClientMessageScreen(
              isClosed: argm['isClosed'],
              id: argm["id"],
              name: argm["name"],
              crm: argm["crm"],
              rating: argm["rating"],
              image: argm["image"],
            ));

      case Routes.searchConsultantScreen:
        final argm = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
            widget: ScreenTitle(
                widget: SearchConsultantScreen(
                  mainAccount: argm["mainAccount"],
                  patientId: argm["patientId"],
                  painLabel: argm['painLabel'],
                  complaint: argm['complaint'],
                )),
            settings: settings)
            : CupertinoPageRoute(
            builder: (context) => SearchConsultantScreen(
              mainAccount: argm["mainAccount"],
              patientId: argm["patientId"],
              painLabel: argm['painLabel'],
              complaint: argm['complaint'],
            ));

      case Routes.payConsultationScreen:
        final argm = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
            widget: ScreenTitle(
                widget: PayConsultationScreen(
                  mainAccount: argm["mainAccount"],
                  patientId: argm["patientId"],
                  painLabel: argm['painLabel'],
                  specializedId: argm["specializedId"],
                  amount: argm["amount"],
                  complaint: argm['complaint'],
                )),
            settings: settings)
            : CupertinoPageRoute(
            builder: (context) => PayConsultationScreen(
              mainAccount: argm["mainAccount"],
              patientId: argm["patientId"],
              painLabel: argm['painLabel'],
              specializedId: argm["specializedId"],
              amount: argm["amount"],
              complaint: argm['complaint'],
            ));


      case Routes.addRecordScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: AddRecordScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => AddRecordScreen());

      case Routes.manageFamilyScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ManageFamilyScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => ManageFamilyScreen());

      case Routes.faqScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: FaqScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => FaqScreen());

      case Routes.contactUsScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ContactUsScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => ContactUsScreen());

      case Routes.profileDetailsScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ProfileDetailsScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => ProfileDetailsScreen());

      case Routes.editProfileScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: EditProfileScreen(
                  name: args ['name'],
                  email: args['email'],
                  phoneNumber: args['phoneNumber'],
                  dateOfBirth: args['dateOfBirth'],
                  cpf: args['cpf'],
                  gender: args['gender'],
                  motherName: args['motherName'],
                  zipcode: args['zipcode'],
                  houseNumber: args['houseNumber'],
                  road: args['road'],
                  neighborhood: args['neighborhood'],
                  complement: args['complement'],
                  city: args['city'],
                  state: args['state'],
                  profilePhoto: args['profilePhoto'],
                ),
                settings: settings)
            : CupertinoPageRoute(builder: (context) => EditProfileScreen(
          name: args ['name'],
          email: args['email'],
          phoneNumber: args['phoneNumber'],
          dateOfBirth: args['dateOfBirth'],
          cpf: args['cpf'],
          gender: args['gender'],
          motherName: args['motherName'],
          zipcode: args['zipcode'],
          houseNumber: args['houseNumber'],
          road: args['road'],
          neighborhood: args['neighborhood'],
          complement: args['complement'],
          city: args['city'],
          state: args['state'],
          profilePhoto: args['profilePhoto'],


        ));

      case Routes.editRecordScreen:
        final argm = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: ScreenTitle(
            widget: EditRecordScreen(
              paramsId: argm["paramsId"],
              image: argm["image"],
              date: argm["date"],
              recordType: argm["recordType"],
              personName: argm["personName"],
              filePath: argm["filePath"],
            )), settings: settings)
            : CupertinoPageRoute(
            builder: (context) => EditRecordScreen(
              paramsId: argm["paramsId"],
              image: argm["image"],
              date: argm["date"],
              recordType: argm["recordType"],
              personName: argm["personName"],
              filePath: argm["filePath"],
            ));

      case Routes.clientEditFamilyScreen:
        final argm = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: ScreenTitle(
            widget: ClientEditFamilyScreen(
              paramsId: argm["paramsId"],
            )), settings: settings)
            : CupertinoPageRoute(
            builder: (context) => ClientEditFamilyScreen(
              paramsId: argm["paramsId"],
            ));



      /// ============ Doctor ================================ ///

      case Routes.doctorCreateProfile1Screen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: DoctorCreateProfile1Screen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => DoctorCreateProfile1Screen());

      case Routes.financialInfoEditScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
            widget: FinancialInfoEditScreen(), settings: settings)
            : CupertinoPageRoute(
            builder: (context) => FinancialInfoEditScreen());

      case Routes.financialInfoScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
            widget: FinancialInfoScreen(), settings: settings)
            : CupertinoPageRoute(
            builder: (context) => FinancialInfoScreen());

      case Routes.couponCode:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
            widget: CouponCode(), settings: settings)
            : CupertinoPageRoute(
            builder: (context) => CouponCode());

      case Routes.pendingFinancialScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
            widget: PendingFinancialScreen(
              crm: args['crm'],
              uf: args['uf'],
              specializations: args['specializations'],
            ), settings: settings)
            : CupertinoPageRoute(
            builder: (context) => PendingFinancialScreen(
                crm: args['crm'],
                uf: args['uf'],
                specializations: args['specializations'],
            ));

      case Routes.notificationDetailsScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
            widget: NotificationDetailsScreen(
              id: args['id'],
            ), settings: settings)
            : CupertinoPageRoute(
            builder: (context) => NotificationDetailsScreen(
              id: args['id'],
            ));

      case Routes.doctorMessageScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
            widget: DoctorMessageScreen(
              id: args['id'],
              ageLocation: args['ageLocation'],
              rating: args['rating'],
              image: args['image'],
              name: args['name'],
            ), settings: settings)
            : CupertinoPageRoute(
            builder: (context) => DoctorMessageScreen(
              id: args['id'],
              ageLocation: args['ageLocation'],
              rating: args['rating'],
              image: args['image'],
              name: args['name'],
            ));

      case Routes.doctorCreateProfile2Screen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: DoctorCreateProfile2Screen(
                  cpf: args['cpf'],
                  dateOfBirth: args['dateOfBirth'],
                  gender: args['gender'],
                  accountType: args['accountType'],
                ), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => DoctorCreateProfile2Screen(
                  cpf: args['cpf'],
                  dateOfBirth: args['dateOfBirth'],
                  gender: args['gender'],
                  accountType: args['accountType'],
                ));

      case Routes.doctorCreateProfile3Screen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: DoctorCreateProfile3Screen(
                  cpf: args['cpf'],
                  dateOfBirth: args['dateOfBirth'],
                  gender: args['gender'],
                  accountType: args['accountType'],
                  annual_income_for_company: args['annual_income_for_company'],
                  business_name: args['business_name'],
                  company_telephone_number: args['company_telephone_number'],
                  monthly_income: args['monthly_income'],

                ), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => DoctorCreateProfile3Screen(
                  cpf: args['cpf'],
                  dateOfBirth: args['dateOfBirth'],
                  gender: args['gender'],
                  accountType: args['accountType'],
                  annual_income_for_company: args['annual_income_for_company'],
                  business_name: args['business_name'],
                  company_telephone_number: args['company_telephone_number'],
                  monthly_income: args['monthly_income'],


                ));

      case Routes.doctorBottomNav:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: DoctorBottomNav(), settings: settings)
            : CupertinoPageRoute(builder: (context) => DoctorBottomNav());

      case Routes.withdrawDetailsScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
            widget: WithdrawDetailsScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => WithdrawDetailsScreen());

      case Routes.doctorNotification:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: DoctorNotification(), settings: settings)
            : CupertinoPageRoute(builder: (context) => DoctorNotification());

      case Routes.doctorProfileDetailsScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: DoctorProfileDetailsScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => DoctorProfileDetailsScreen());

      case Routes.doctorEditProfileScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: DoctorEditProfileScreen(
                  zipcode: args['zipcode'],
                  state: args['state'],
                  neighborhood: args['neighborhood'],
                  city: args['city'],
                  complement: args['complement'],
                  dateOfBirth: args['dateOfBirth'],
                  email: args['email'],
                  annualIncomeCompany: args['annualIncomeCompany'],
                  companyName: args['companyName'],
                  companyPhone: args['companyPhone'],
                  monthlyIncome: args['monthlyIncome'],
                  number: args['number'],
                  phoneNumber: args['phoneNumber'],
                  profilePicture: args['profilePicture'],
                  selectedGender: args['selectedGender'],
                  serve: args['serve'],
                  cpf: args['cpf'],
                  street: args['street'],
                  userName: args['userName'],


                ), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => DoctorEditProfileScreen(

                  zipcode: args['zipcode'],
                  state: args['state'],
                  neighborhood: args['neighborhood'],
                  city: args['city'],
                  cpf: args['cpf'],
                  complement: args['complement'],
                  dateOfBirth: args['dateOfBirth'],
                  email: args['email'],
                  annualIncomeCompany: args['annualIncomeCompany'],
                  companyName: args['companyName'],
                  companyPhone: args['companyPhone'],
                  monthlyIncome: args['monthlyIncome'],
                  number: args['number'],
                  phoneNumber: args['phoneNumber'],
                  profilePicture: args['profilePicture'],
                  selectedGender: args['selectedGender'],
                  serve: args['serve'],
                  street: args['street'],
                  userName: args['userName'],



                ));

      case Routes.pendingMedicalNumber:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: PendingMedicalNumber(), settings: settings)
            : CupertinoPageRoute(builder: (context) => PendingMedicalNumber());

      case Routes.pendingSpecialization:
        final argm = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: ScreenTitle(
            widget: PendingSpecialization(
              uf: argm["uf"],
              crm: argm["crm"],
            )), settings: settings)
            : CupertinoPageRoute(
            builder: (context) => PendingSpecialization(
                            uf: argm["uf"],
                            crm: argm["crm"],
            ));

      case Routes.pendingPersonalData1:
        final argm = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: ScreenTitle(
            widget: PendingPersonalData1(
              uf: argm["uf"],
              crm: argm["crm"],
              specializations: argm["specializations"],
              bankType: argm["bankType"],
              bankName: argm["bankName"],
              bankCpf: argm["bankCpf"],
              bankAccountNumber: argm["bankAccountNumber"],
              bankAccountDv: argm["bankAccountDv"],
              currentAccount: argm["currentAccount"],
              currentDv: argm["currentDv"],
            )), settings: settings)
            : CupertinoPageRoute(
            builder: (context) => PendingPersonalData1(
              uf: argm["uf"],
              crm: argm["crm"],
              specializations: argm["specializations"],
              bankType: argm["bankType"],
              bankName: argm["bankName"],
              bankCpf: argm["bankCpf"],
              bankAccountNumber: argm["bankAccountNumber"],
              bankAccountDv: argm["bankAccountDv"],
              currentAccount: argm["currentAccount"],
              currentDv: argm["currentDv"],
            ));

      case Routes.pendingPersonalData2:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: PendingPersonalData2(), settings: settings)
            : CupertinoPageRoute(builder: (context) => PendingPersonalData2());

      case Routes.addVideoScreen:
        final argm = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: ScreenTitle(
            widget: AddVideoScreen(
              uf: argm["uf"],
              crm: argm["crm"],
              specializations: argm["specializations"],
              bankType: argm["bankType"],
              bankName: argm["bankName"],
              bankCpf: argm["bankCpf"],
              bankAccountNumber: argm["bankAccountNumber"],
              bankAccountDv: argm["bankAccountDv"],
              currentAccount: argm["currentAccount"],
              currentDv: argm["currentDv"],
              zip: argm["zip"],
              address: argm["address"],
              houseNumber: argm["houseNumber"],
              road: argm["road"],
              neighbour: argm["neighbour"],
              complement: argm["complement"],
              city: argm["city"],
              state: argm["state"],
            )), settings: settings)
            : CupertinoPageRoute(
            builder: (context) => AddVideoScreen(
              uf: argm["uf"],
              crm: argm["crm"],
              specializations: argm["specializations"],
              bankType: argm["bankType"],
              bankName: argm["bankName"],
              bankCpf: argm["bankCpf"],
              bankAccountNumber: argm["bankAccountNumber"],
              bankAccountDv: argm["bankAccountDv"],
              currentAccount: argm["currentAccount"],
              currentDv: argm["currentDv"],
              zip: argm["zip"],
              address: argm["address"],
              houseNumber: argm["houseNumber"],
              road: argm["road"],
              neighbour: argm["neighbour"],
              complement: argm["complement"],
              city: argm["city"],
              state: argm["state"],

            ));

      case Routes.medicalInformationScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: MedicalInformationScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => MedicalInformationScreen());

      case Routes.mediInfoEditScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: MediInfoEditScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => MediInfoEditScreen());

      case Routes.choseDoctorScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
            widget: ChoseDoctorScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => ChoseDoctorScreen());

      default:
        return null;
    }
  }
}

//  weenAnimationBuilder(
//   child: Widget,
//   tween: Tween<double>(begin: 0, end: 1),
//   duration: Duration(milliseconds: 1000),
//   curve: Curves.bounceIn,
//   builder: (BuildContext context, double _val, Widget child) {
//     return Opacity(
//       opacity: _val,
//       child: Padding(
//         padding: EdgeInsets.only(top: _val * 50),
//         child: child
//       ),
//     );
//   },
// );

class _FadedTransitionRoute extends PageRouteBuilder {
  final Widget widget;
  @override
  final RouteSettings settings;

  _FadedTransitionRoute({required this.widget, required this.settings})
      : super(
          settings: settings,
          reverseTransitionDuration: const Duration(milliseconds: 1),
          pageBuilder: (BuildContext context, Animation<double> animation,
              Animation<double> secondaryAnimation) {
            return widget;
          },
          transitionDuration: const Duration(milliseconds: 1),
          transitionsBuilder: (BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
              Widget child) {
            return FadeTransition(
              opacity: CurvedAnimation(
                parent: animation,
                curve: Curves.ease,
              ),
              child: child,
            );
          },
        );
}

class ScreenTitle extends StatelessWidget {
  final Widget widget;

  const ScreenTitle({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: .5, end: 1),
      duration: const Duration(milliseconds: 500),
      curve: Curves.bounceIn,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: child,
        );
      },
      child: widget,
    );
  }
}
