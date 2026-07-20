import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:weslley_brito/constants/app_constants.dart';
import 'package:weslley_brito/features/doctor/create_profile/data/post_patient_create_profile_api.dart';
import 'package:weslley_brito/helpers/di.dart';
import 'package:weslley_brito/helpers/toast.dart';
import 'package:weslley_brito/networks/rx_base.dart';

final class PostDoctorCreateProfileRx extends RxResponseInt<Map<String, dynamic>> {
  final api = PostDoctorCreateProfileApi.instance;

  PostDoctorCreateProfileRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> doctorCreateProfileApi({
    required String date_of_birth,
    required String cpf_personal,
    required String gender,
    required String account_type,
    required String monthly_income,
    required String annual_income_for_company,
    required String company_telephone_number,
    required String business_name,
    required File? profile_picture,
  }) async {
    try {
      Map<String, dynamic> data = await api.doctorCreateProfile(
        date_of_birth: date_of_birth,
        cpf_personal: cpf_personal,
        gender: gender,
        account_type: account_type,
        monthly_income: monthly_income,
        annual_income_for_company: annual_income_for_company,
        company_telephone_number: company_telephone_number,
        business_name: business_name,
        profile_picture: profile_picture,
      );

      await handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(Map<String, dynamic> data) {
    // Save profile creation status
    appData.write(kKeyProfileCreate, true);

    // Show success message
    ToastUtil.showShortToast("Profile created successfully");

    // Add the data to the stream
    dataFetcher.sink.add(data);

    return data;
  }

  @override
  handleErrorWithReturn(dynamic error) {
    // Handle API error using DioException
    if (error is DioException) {
      final message = error.response?.data["message"] ?? "Something went wrong";
      ToastUtil.showShortToast(message);
    } else {
      ToastUtil.showShortToast("Unknown error occurred");
    }

    // Log the error and add it to the stream
    log("❌ Error: $error");
    dataFetcher.sink.addError(error);

    return false;
  }
}