import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:weslley_brito/helpers/toast.dart';
import 'package:weslley_brito/networks/dio/dio.dart';
import 'package:weslley_brito/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class PostPatientCreateProfileApi {
  static final PostPatientCreateProfileApi _singleton = PostPatientCreateProfileApi._internal();
  PostPatientCreateProfileApi._internal();
  static PostPatientCreateProfileApi get instance => _singleton;

  Future<Map<String, dynamic>> PatientCreateProfile({
    required File profile_photo,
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


  }) async {
    try {
      // Convert File to MultipartFile
      String fileName = profile_photo.path.split('/').last;
      MultipartFile multipartImage = await MultipartFile.fromFile(
        profile_photo.path,
        filename: fileName,
      );

      FormData formData = FormData.fromMap({

        "profile_photo": multipartImage,
        "date_of_birth": date_of_birth,
        "cpf": cpf,
        "gender": gender,
        "mother_name": mother_name,
        "zipcode": zipcode,
        "house_number": house_number,
        "road": road,
        "neighborhood": neighborhood,
        "complement":complement,
        "city": city,
        "state": state,


      });

      Response response = await postHttp(Endpoints.patientCreateProfileApi(), formData);

      if (response.statusCode == 200) {
        final data = json.decode(json.encode(response.data));
        ToastUtil.showShortToast("Profile updated successfully");
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
