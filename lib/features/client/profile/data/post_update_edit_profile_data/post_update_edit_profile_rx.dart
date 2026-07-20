import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rxdart/rxdart.dart';
import 'package:weslley_brito/features/client/profile/data/post_update_edit_profile_data/post_update_edit_profile_api.dart';
import 'package:weslley_brito/helpers/toast.dart';
import 'package:weslley_brito/networks/rx_base.dart';

final class PostUpdateEditProfileRx extends RxResponseInt<Map<String, dynamic>> {
  final api = PostUpdateEditProfileApi.instance;

  PostUpdateEditProfileRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  /// Call this method to update profile
  Future<bool>patientEditProfileApi({
    required String date_of_birth,
    required String cpf,
    required String gender,
    required String mother_name,
    required String zipcode,
    required String house_number,
    required String road,
    required String neighborhood,
    required String complement,
    required String city,
    required String state,
    required String name,
    required String email,
    required String phone,
    required XFile? profile_photo,
  }) async {
    try {
      // Send the request to the API
      Map<String, dynamic> data = await api.patientEditProfile(
          date_of_birth:date_of_birth,
          cpf: cpf,
          gender: gender,
          mother_name: mother_name,
          zipcode: zipcode,
          house_number: house_number,
          road: road,
          neighborhood: neighborhood,
          complement: complement,
          city: city,
          state: state,
          name: name,
          email: email,
          phone: phone,
          profile_photo: profile_photo,

      );

      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(Map<String, dynamic> data) {
    log("✅ Profile update successful");
    return data;
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      final message = error.response?.data["message"] ?? "Something went wrong";
      ToastUtil.showShortToast(message);
    } else {
      ToastUtil.showShortToast("Unknown error occurred");
    }

    log("❌ Error: $error");
    dataFetcher.sink.addError(error);
    return false;
  }
}
