import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';



final class EditDoctorProfileApi {

  static final  EditDoctorProfileApi _singleton = EditDoctorProfileApi._internal();

  EditDoctorProfileApi._internal();

  static  EditDoctorProfileApi get instance => _singleton;

  Future<Map<String, dynamic>> editApi({
    required String gender,
    required String cpf,
    required String date_of_birth,
    required String phone_number,
    required String email,
    required String name,
    required String zipcode,
    required String company_name,
    required String company_phone,
    required String annual_income_company,
    required String monthly_income,
    required String account_type,
    required String state,
    required String city,
    required String complement,
    required String neighborhood,
    required String street,
    required String number,
      XFile? profile_picture,
   }) async {

    try {
      MultipartFile? multipartImage;

      if (profile_picture != null && profile_picture.path.isNotEmpty) {
        String fileName = profile_picture.path.split('/').last;
        multipartImage = await MultipartFile.fromFile(
          profile_picture.path,
          filename: fileName,
        );
      } else {
        multipartImage = null; // or handle accordingly
      }

      // Create the request data map
      FormData data = FormData.fromMap({
        "state": state,
        "city": city,
        "complement": complement,
        "neighborhood": neighborhood,
        "street": street,
        "number": number,
        "zipcode": zipcode,
        "company_name": company_name,
        "company_phone": company_phone,
        "annual_income_company": annual_income_company,
        "monthly_income": monthly_income,
        "account_type": account_type,
        "gender": gender,
        "cpf": cpf,
        "date_of_birth": date_of_birth,
        "phone_number": phone_number,
        "email": email,
        "name": name,
        "profile_picture": multipartImage,
      });

      // Make the POST request
      Response response = ( await postHttp(Endpoints.doctorProfileUpdate(), data));

      if (response.statusCode == 200) {
        final data = json.decode(json.encode(response.data));
        //ToastUtil.showShortToast(' verified Successfully');
        return data;

      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      print("Error during load data: $error");
      rethrow;
    }
  }
}
