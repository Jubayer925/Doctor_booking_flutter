import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:weslley_brito/networks/dio/dio.dart';
import 'package:weslley_brito/networks/endpoints.dart';
import 'package:weslley_brito/networks/exception_handler/data_source.dart';

final class PostDoctorCreateProfileApi {
  static final PostDoctorCreateProfileApi _singleton = PostDoctorCreateProfileApi._internal();
  PostDoctorCreateProfileApi._internal();
  static PostDoctorCreateProfileApi get instance => _singleton;

  Future<Map<String, dynamic>> doctorCreateProfile({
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
      FormData formData = FormData.fromMap({
        "date_of_birth": date_of_birth,
        "cpf_personal": cpf_personal,
        "gender": gender,
        "account_type": account_type,
        "monthly_income": monthly_income,
        "annual_income_for_company": annual_income_for_company,
        "company_telephone_number": company_telephone_number,
        "business_name": business_name,
      });

      // Add profile picture if provided
      if (profile_picture != null && await profile_picture.exists()) {
        String fileName = profile_picture.path.split('/').last;
        MultipartFile multipartImage = await MultipartFile.fromFile(
          profile_picture.path,
          filename: fileName,
        );
        formData.files.add(MapEntry('profile_picture', multipartImage));
      }

      Response response = await postHttp(Endpoints.doctorCreateProfileApi(), formData);

      if (response.statusCode == 200) {
        final data = json.decode(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      print("Error during doctor profile creation: $error");
      rethrow;
    }
  }
}