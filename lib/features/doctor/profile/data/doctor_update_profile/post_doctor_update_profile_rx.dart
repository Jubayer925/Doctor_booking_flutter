// import 'dart:developer';
// import 'dart:io';
// import 'package:dio/dio.dart';
// import 'package:rxdart/rxdart.dart';
// import 'package:weslley_brito/features/doctor/profile/data/doctor_update_profile/post_doctor_update_profile_api.dart';
// import 'package:weslley_brito/helpers/toast.dart';
// import 'package:weslley_brito/networks/rx_base.dart';
//
// final class PostDoctorUpdateProfileRx extends RxResponseInt<Map<String, dynamic>> {
//   final api = PostDoctorUpdateProfileApi.instance;
//
//   PostDoctorUpdateProfileRx({required super.empty, required super.dataFetcher});
//
//   ValueStream get getFileData => dataFetcher.stream;
//
//   /// Call this method to update profile
//   Future<bool>doctorEditProfileApi({
//     required String name,
//     required String email,
//     required String phone_number,
//     required String date_of_birth,
//     required String cpf,
//     required String gender,
//     required String account_type,
//     required String neighborhood,
//     required String complement,
//     required String city,
//     required String state,
//     required String name,
//     required String email,
//     required String phone,
//     required File profile_photo,
//   }) async {
//     try {
//       // Send the request to the API
//       Map<String, dynamic> data = await api.doctorEditProfile(
//         date_of_birth:date_of_birth,
//         cpf: cpf,
//         gender: gender,
//         mother_name: mother_name,
//         zipcode: zipcode,
//         house_number: house_number,
//         road: road,
//         neighborhood: neighborhood,
//         complement: complement,
//         city: city,
//         state: state,
//         name: name,
//         email: email,
//         phone: phone,
//         profile_photo: profile_photo,
//
//       );
//
//       handleSuccessWithReturn(data);
//       return true;
//     } catch (error) {
//       return handleErrorWithReturn(error);
//     }
//   }
//
//   @override
//   handleSuccessWithReturn(Map<String, dynamic> data) {
//     log("✅ Profile update successful");
//     return data;
//   }
//
//   @override
//   handleErrorWithReturn(dynamic error) {
//     if (error is DioException) {
//       final message = error.response?.data["message"] ?? "Something went wrong";
//       ToastUtil.showShortToast(message);
//     } else {
//       ToastUtil.showShortToast("Unknown error occurred");
//     }
//
//     log("❌ Error: $error");
//     dataFetcher.sink.addError(error);
//     return false;
//   }
// }
