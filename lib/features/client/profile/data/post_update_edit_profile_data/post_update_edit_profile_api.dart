import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:weslley_brito/helpers/toast.dart';
import 'package:weslley_brito/networks/dio/dio.dart';
import 'package:weslley_brito/networks/exception_handler/data_source.dart';
import '/networks/endpoints.dart';

final class PostUpdateEditProfileApi {
  static final PostUpdateEditProfileApi _singleton = PostUpdateEditProfileApi._internal();
  PostUpdateEditProfileApi._internal();
  static PostUpdateEditProfileApi get instance => _singleton;

  Future<Map<String, dynamic>> patientEditProfile({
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
      MultipartFile? multipartImage;

      if (profile_photo != null && profile_photo.path.isNotEmpty) {
        String fileName = profile_photo.path.split('/').last;
        multipartImage = await MultipartFile.fromFile(
          profile_photo.path,
          filename: fileName,
        );
      } else {
        multipartImage = null; // or handle accordingly
      }

      FormData formData = FormData.fromMap({
        "name": name,
        "profile_photo": multipartImage,
        "email": email,
        "phone": phone,
        "date_of_birth": date_of_birth,
        "cpf": cpf,
        "gender": gender,
        "mother_name": mother_name,
        "zipcode": zipcode,
        "house_number": house_number,
        "road": road,
        "neighborhood": neighborhood,
        "complement": complement,
        "city": city,
        "state": state,


      });

      Response response = await postHttp(Endpoints.patientUpdateProfileDetailsApi(), formData);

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
