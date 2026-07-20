import 'package:rxdart/rxdart.dart';
import 'package:weslley_brito/features/client/consultations/model/patient_consultation_model.dart';
import 'package:weslley_brito/features/client/create_profile/data/post_patient_create_profile__rx.dart';
import 'package:weslley_brito/features/client/home/model/patients_home_model.dart';
import 'package:weslley_brito/features/client/notifications/data/get_notification/get_rx.dart';
import 'package:weslley_brito/features/client/notifications/model/client_notification_model.dart';

import 'package:weslley_brito/features/client/profile/data/post_update_edit_profile_data/post_update_edit_profile_rx.dart';
import 'package:weslley_brito/features/client/profile/data/profile_details_screen_data/get_patient_profile_details_rx.dart';
import 'package:weslley_brito/features/client/profile/model/patient_details_screen_model/patient_profile_details_model.dart';

import 'package:weslley_brito/features/client/medical_reports/presentation/model/get_medical_reports_mode.dart';
import 'package:weslley_brito/features/client/profile/model/patients_account_model.dart';
import 'package:weslley_brito/features/doctor/consultations/model/available_consultation_model.dart';
import 'package:weslley_brito/features/doctor/consultations/model/consultation_detail_model.dart';

import 'package:weslley_brito/features/doctor/create_profile/data/post_doctor_create_profile__rx.dart';
import 'package:weslley_brito/features/doctor/notification/model/doctor_notification_model.dart';
import 'package:weslley_brito/features/doctor/notification/model/view_noti_detail_model.dart';
import 'package:weslley_brito/features/doctor/patients/model/patients_history_model.dart';
import 'package:weslley_brito/features/doctor/pending_info/model/specialization_data_model.dart';
import 'package:weslley_brito/features/doctor/profile/data/doctor_profile_details_data/get_doctor_profile_details_rx.dart';
import 'package:weslley_brito/features/doctor/profile/model_data/doctor_profile_details_model_data/doctor_profile_details_model.dart';

import 'package:weslley_brito/features/doctor/home/model/verification_status_model.dart';
import 'package:weslley_brito/features/doctor/profile/model_data/financial_model.dart';
import 'package:weslley_brito/features/doctor/profile/model_data/get_medical_info.dart';
import 'package:weslley_brito/features/doctor/wallet/model/my_wallet_model.dart';
import 'package:weslley_brito/features/doctor/wallet/model/transaction_model.dart';


import '../features/auth/data/log_out_data/rx.dart';
import '../features/auth/data/login_data/rx.dart';
import '../features/auth/data/resend_otp/rx.dart';
import '../features/auth/data/signUp_data/rx.dart';
import '../features/auth/data/social_login/rx.dart';
import '../features/auth/data/verify_email/rx.dart';
import '../features/auth/presentation/forgot_pass/data/reset_pass/rx.dart';
import '../features/auth/presentation/forgot_pass/data/rx.dart';
import '../features/auth/presentation/forgot_pass/data/verify_otp/rx.dart';
import '../features/client/consultations/data/get_rx.dart';
import '../features/client/consultations/delete_data/rx.dart';
import '../features/client/home/data/add_family_data/rx.dart';
import '../features/client/home/data/edit_family_data/rx.dart';
import '../features/client/home/data/get_patient_home/get_rx.dart';
import '../features/client/medical_reports/presentation/data/add_medical_record/rx.dart';
import '../features/client/medical_reports/presentation/data/delete_record/rx.dart';
import '../features/client/medical_reports/presentation/data/edit_medical_record/rx.dart';
import '../features/client/medical_reports/presentation/data/get_medical_report_rx.dart';
import '../features/client/notifications/data/mark_read_notification/rx.dart';
import '../features/client/profile/data/delete_family_member/rx.dart';
import '../features/client/profile/data/patients_account/get_rx.dart';
import '../features/client/start_consultations/data/book_consultation/rx.dart';
import '../features/client/start_consultations/data/check_coupon/rx.dart';
import '../features/doctor/consultations/data/available_consultation_detail/get_rx.dart';
import '../features/doctor/consultations/data/get_rx.dart';
import '../features/doctor/doctor_chat/data/end_consultation/rx.dart';
import '../features/doctor/doctor_chat/data/get_message/get_doctor_chat_rx.dart';
import '../features/doctor/doctor_chat/data/ratting/rx.dart';
import '../features/doctor/doctor_chat/data/send_message/doctor_chat_rx.dart';
import '../features/doctor/doctor_chat/model/GetChatModel.dart';
import '../features/doctor/home/data/get_rx.dart';
import '../features/doctor/home/data/post_online_status/rx.dart';
import '../features/doctor/notification/data/accept_consultation/rx.dart';
import '../features/doctor/notification/data/get_notification/get_rx.dart';
import '../features/doctor/notification/data/mark_read/rx.dart';
import '../features/doctor/notification/data/notification_detail/get_rx.dart';
import '../features/doctor/patients/data/get_patient_history/get_rx.dart';
import '../features/doctor/pending_info/data/get_rx.dart';
import '../features/doctor/pending_info/data/store_medical_info_verify/rx.dart';
import '../features/doctor/profile/data/create_cupon/rx.dart';
import '../features/doctor/profile/data/delete_coupon/rx.dart';
import '../features/doctor/profile/data/doctor_coupons/get_doctor_coupon_rx.dart';
import '../features/doctor/profile/data/edit_financial/rx.dart';
import '../features/doctor/profile/data/edit_medical/rx.dart';
import '../features/doctor/profile/data/edit_profile/rx.dart';
import '../features/doctor/profile/data/financial_data/get_financial_data_rx.dart';
import '../features/doctor/profile/data/get_medical_info/get_medical_info_rx.dart';
import '../features/doctor/profile/model_data/get_doctor_coupon.dart';
import '../features/doctor/wallet/data/get_my_wallet/get_rx.dart';
import '../features/doctor/wallet/data/get_transaction/get_rx.dart';
import '../features/doctor/wallet/data/withdraw_data/rx.dart';


/// ============================ Auth ==================
LogInApiRx logInApiRxObj = LogInApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

RegisterApiRx registerApiRxObj = RegisterApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

VerifyEmailApiRx verifyEmailApiRxObj = VerifyEmailApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

ResendOtpApiRx resendOtpApiRxObj = ResendOtpApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

LogOutApiRx logOutApiRxObj = LogOutApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

ForgotPasswordApiRx forgotPasswordApiRxObj = ForgotPasswordApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

VerifyOtpApiRx verifyOtpApiRxObj = VerifyOtpApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

ResetPasswordApiRx resetPasswordApiRxObj = ResetPasswordApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);


PostUpdateEditProfileRx postUpdateEditProfileRxObj = PostUpdateEditProfileRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

// PostDoctorUpdateProfileRx postDoctorUpdateProfileRxObj = PostDoctorUpdateProfileRx(
//   empty: <String, dynamic>{},
//   dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

PostPatientCreateProfileRx postPatientCreateProfileRxObj = PostPatientCreateProfileRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

PostDoctorCreateProfileRx postDoctorCreateProfileRxObj = PostDoctorCreateProfileRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

GetPatientProfileDetailsRx getPatientProfileDetailsApiObj = GetPatientProfileDetailsRx(
  empty:  PatientProfileDetailsModel(),
  dataFetcher: BehaviorSubject<PatientProfileDetailsModel>(),
);


GetDoctorProfileDetailsRx getDoctorProfileDetailsRxObj = GetDoctorProfileDetailsRx(
  empty:  DoctorProfileDetailsModel(),
  dataFetcher: BehaviorSubject<DoctorProfileDetailsModel>(),
);

DeleteFamilyMemberApiRx deleteFamilyMemberApiRxObj = DeleteFamilyMemberApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

DeleteRecordApiRx deleteRecordApiRxObj = DeleteRecordApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

AddFamilyMemberApiRx addFamilyMemberApiRxObj = AddFamilyMemberApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

AddMedicalRecordApiRx addMedicalRecordApiRxObj = AddMedicalRecordApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

EditMedicalRecordApiRx editMedicalRecordApiRxObj = EditMedicalRecordApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

EditFamilyMemberApiRx editFamilyMemberApiRxObj = EditFamilyMemberApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

CreateCouponApiRx createCouponApiRxObj = CreateCouponApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

DeleteCouponApiRx deleteCouponApiRxObj = DeleteCouponApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);


DeleteConsultationApiRx deleteConsultationApiRxObj = DeleteConsultationApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

EditFinancialApiRx editFinancialApiRxObj = EditFinancialApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

EditMedicalApiRx editMedicalApiRxObj = EditMedicalApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

EditDoctorProfileApiRx editDoctorProfileApiRxObj = EditDoctorProfileApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

MedicalInfoVerifyApiRx medicalInfoVerifyApiRxRxObj = MedicalInfoVerifyApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

CheckCouponApiRx checkCouponApiRxObj = CheckCouponApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

BookApiRx bookApiRxObj = BookApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

DoctorMarkReadApiRx doctorMarkReadApiRxObj = DoctorMarkReadApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

AcceptConsultationRx acceptConsultationRxObj = AcceptConsultationRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

WithdrawRx withdrawRxObj = WithdrawRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

ClientMarkReadApiRx clientMarkReadApiRxObj = ClientMarkReadApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

DoctorChatRx doctorChatRxObj = DoctorChatRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

SocialLogInApiRx socialLogInApiRxObj = SocialLogInApiRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

EndConsultationRx endConsultationRxObj = EndConsultationRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

ConsultationRattingRx consultationRattingRxObj = ConsultationRattingRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);

DoctorOnlineRx doctorOnlineRxObj = DoctorOnlineRx(
  empty: <String, dynamic>{},
  dataFetcher: BehaviorSubject<Map<String, dynamic>>(),);



/// ======================= get api =======================
GetPatientAccountsApiRx getPatientAccountsApiRxObj = GetPatientAccountsApiRx(
    empty: PatientAccountsModel(),
    dataFetcher: BehaviorSubject<PatientAccountsModel>());

GetMedicalReportsApiRx getMedicalReportsApiRxObj = GetMedicalReportsApiRx(
    empty: GetMedicalReportsModel(),
    dataFetcher: BehaviorSubject<GetMedicalReportsModel>());

GetPatientHomeApiRx getPatientHomeApiRxObj = GetPatientHomeApiRx(
    empty: PatientsHomeModel(),
    dataFetcher: BehaviorSubject<PatientsHomeModel>());

GetVerificationStatusApiRx getVerificationStatusApiRxObj = GetVerificationStatusApiRx(
    empty: VerificationStatusModel(),
    dataFetcher: BehaviorSubject<VerificationStatusModel>());


GetDoctorCouponRx getDoctorCouponRxObj = GetDoctorCouponRx(
    empty: DoctorCouponModel(),
    dataFetcher: BehaviorSubject<DoctorCouponModel>());

GetPatientConsultationApiRx getPatientConsultationApiRxObj = GetPatientConsultationApiRx(
    empty: PatientConsultationModel(),
    dataFetcher: BehaviorSubject<PatientConsultationModel>());

GetFinancialInfoRx getFinancialInfoRxObj = GetFinancialInfoRx(
    empty: FinancialDetailModel(),
    dataFetcher: BehaviorSubject<FinancialDetailModel>());

GetMedicalInfoRx getMedicalInfoRxObj = GetMedicalInfoRx(
    empty: MedicalInfoModel(),
    dataFetcher: BehaviorSubject<MedicalInfoModel>());

GetSpecializationDataApiRx getSpecializationDataApiRxObj = GetSpecializationDataApiRx(
    empty: SpecializationDataModel(),
    dataFetcher: BehaviorSubject<SpecializationDataModel>());

GetDoctorNotificationApiRx getDoctorNotificationApiRxObj = GetDoctorNotificationApiRx(
    empty: DoctorNotificationModel(),
    dataFetcher: BehaviorSubject<DoctorNotificationModel>());

DoctorNotificationDetailRx doctorNotificationDetailRxObj = DoctorNotificationDetailRx(
    empty: ViewNotificationDetailsModel(),
    dataFetcher: BehaviorSubject<ViewNotificationDetailsModel>());

AvailableConsultationRx availableConsultationRxObj = AvailableConsultationRx(
    empty: AvailableConsultationModel(),
    dataFetcher: BehaviorSubject<AvailableConsultationModel>());

AvailableConsultationDetailRx availableConsultationDetailRxObj = AvailableConsultationDetailRx(
    empty: ConsultationDetailModel(),
    dataFetcher: BehaviorSubject<ConsultationDetailModel>());

GetPatientHistoryRx getPatientHistoryRxObj = GetPatientHistoryRx(
    empty: PatientsHistoryModel(),
    dataFetcher: BehaviorSubject<PatientsHistoryModel>());

GetMyWalletRx getMyWalletRxObj = GetMyWalletRx(
    empty: MyWalletModel(),
    dataFetcher: BehaviorSubject<MyWalletModel>());

TransactionHistoryRx transactionHistoryRxObj = TransactionHistoryRx(
    empty: TransactionModel(),
    dataFetcher: BehaviorSubject<TransactionModel>());

GetClientNotificationApiRx getClientNotificationApiRxObj = GetClientNotificationApiRx(
    empty: ClientNotificationModel(),
    dataFetcher: BehaviorSubject<ClientNotificationModel>());

    GetDoctorChatRx getDoctorChatMessagesRxObj = GetDoctorChatRx(
    empty: [],
    dataFetcher: BehaviorSubject<List<DoctorChatModel>>());


