

//const String baseUrl = "https://eebf15193e32.ngrok-free.app/api";
const String baseUrl = "https://app.doutorfacil.app/api";

class Endpoints {
  Endpoints._();



  ///>>>>>>>>>>>>>>>>>>>>> auth and forget >>>>>>>>>>>>>>>>>>>>>>>>>
  static String login() => "/auth/login";
  static String register() => "/auth/register";
  static String verifyEmail() => "/auth/verify-email";
  static String resendOtp() => "/auth/resend-otp";
  static String logout() =>"/auth/logout";
  static String forgotPassword() =>"/auth/forgot-password";
  static String verifyOtp() =>"/auth/verify-otp";
  static String resetPassword() =>"/auth/reset-password";
  static String socialLogin() =>"/social-login";



  ///>>>>>>>>>>>>>>>>>>>>>>>>>>> Client & Doctor Profile >>>>>>>>>>>>>>>>>>>>>>>>>>
  static String patientProfileDetailsApi() =>"/patient/profile/details";
  static String patientUpdateProfileDetailsApi() =>"/patient/update/profile/details";
  static String patientCreateProfileApi() =>"/patient/create-profile";
  static String doctorCreateProfileApi() =>"/doctor/create-profile";
  static String doctorProfileDetailsApi() =>"/doctor/profile/details";
  static String doctorUpdateProfileDetailsApi() =>"/doctor/profile/update";



 /// ==================== Patients ========================
  static String patientsAccount() =>"/patient/accounts";
  static String addFamily() =>"/patient/add/member/account";
  static String getMedicalRecord() =>"/patient/medical-record";
  static String deleteFamily(dynamic id) =>"/patient/delete/member/account/$id";
  static String deleteRecord(dynamic id) =>"/patient/medical-record/delete/$id";
  static String addMedicalRecord() =>"/patient/medical-record/store";
  static String patientsHome() =>"/patient/home";
  static String book() =>"/patient/consultations";
  static String checkCoupon() =>"/patient/check-coupon";
  static String clientNotification() =>"/patient/notifications";
  static String clientNotificationRead(dynamic id) =>"/patient/notifications/$id/read";
  static String deleteConsultation(dynamic id) =>"/patient/consultations/delete/$id";
  static String patientConsultationDetail() =>"/patient/consultation-details";
  static String editFamily(dynamic paramsId) =>"/patient/update/member/account/$paramsId";
  static String editMedicalRecord(dynamic paramsId) =>"/patient/medical-record/update/$paramsId";


  /// =============================== doctor ==================== ///
  static String doctorVerificationStatus() =>"/doctor/profile/verification-status";
  static String doctorCoupons() =>"/doctor/coupons";
  static String createCoupons() =>"/doctor/coupons/create";
  static String financialDetails() =>"/doctor/financial/details";
  static String financialUpdate() =>"/doctor/financial/update";
  static String doctorMedicalDetails() =>"/doctor/medical/details";
  static String doctorMedicalUpdate() =>"/doctor/medical/update";
  static String doctorProfileUpdate() =>"/doctor/profile/update";
  static String getSpecialization() =>"/specializations";
  static String medicalInfVerify() =>"/doctor/medical-info-verify";
  static String doctorNotification() =>"/doctor/notifications";
  static String myWallet() =>"/doctor/my-wallet";
  static String withdrawRequest() =>"/doctor/withdraw-request";
  static String transactionHistory() =>"/doctor/transaction-history";
  static String doctorAvailableConsultation() =>"/doctor/available/consultation";
  static String notificationRead(dynamic id) =>"/doctor/notifications/$id/read";
  static String deleteCoupon(dynamic id) =>"/doctor/coupons/delete/$id";
  static String viewNotificationDetail(dynamic id) =>"/doctor/consultations/$id";
  static String acceptConsultation(dynamic id) =>"/doctor/consultations/$id/accept";
  static String  consultationDetails(dynamic id) =>"/doctor/consultation/details/$id";
  static String  getPatientHistory() =>"/doctor/patient/history";
  static String  doctorOnlineStatus() =>"/doctor/update-online-status";

  /// =============================== chat ==================== ///
  static String  chatSendMessage() =>"/chat/send-message";
  static String  chatGetMessages(String id) =>"/chat/history?consultation_id=$id";
  static String  endConsultation(dynamic id) =>"/doctor/end-consultation/$id";
  static String  consultationRatting() =>"/consultation/ratting";

}

final class PaymentGateway {
  PaymentGateway._();
  static String gateway() => "/create-payment-intent";
}

final class NetworkConstants {
  NetworkConstants._();
  static const ACCEPT = "Accept";
  static const APP_KEY = "App-Key";
  static const ACCEPT_LANGUAGE = "Accept-Language";
  static const ACCEPT_LANGUAGE_VALUE = "pt";
  static const APP_KEY_VALUE = String.fromEnvironment("APP_KEY_VALUE");
  static const ACCEPT_TYPE = "application/json";
  static const AUTHORIZATION = "Authorization";
  static const CONTENT_TYPE = "content-Type";
}
