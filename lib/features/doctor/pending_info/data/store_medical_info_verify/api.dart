import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';

final class MedicalInfoVerifyApi {
  static final MedicalInfoVerifyApi _singleton = MedicalInfoVerifyApi._internal();

  MedicalInfoVerifyApi._internal();
  static MedicalInfoVerifyApi get instance => _singleton;

  Future<Map<String, dynamic>> verifyApi({
    required String state,
    required String city,
    required String complement,
    required String neighborhood,
    required String road_number,
    required String house_number,
    required String address,
    required String zipcode,
    required String current_dv,
    required String current_account_number,
    required String dv,
    required String account_number,
    required String account_type_bank,
    required String bank_name,
    required String cpf_bank,
    required dynamic specialization,
    required String uf,
    required String crm,
    required File? video_path,
  }) async {
    try {
      // Create the request data using FormData
      FormData formData = FormData.fromMap({
        "state": state,
        "city": city,
        "complement": complement,
        "neighborhood": neighborhood,
        "road_number": road_number,
        "house_number": house_number,
        "address": address,
        "zipcode": zipcode,
        "current_dv": current_dv,
        "current_account_number": current_account_number,
        "dv": dv,
        "account_number": account_number,
        "account_type_bank": account_type_bank,
        "bank_name": bank_name,
        "cpf_bank": cpf_bank,
        "uf": uf,
        "crm": crm,
      });

      if (video_path != null && await File(video_path.path).exists()) {
        formData.files.add(MapEntry('avatar', await MultipartFile.fromFile(video_path.path)));
      }
      // Add specialization[] entries manually
      for (var item in specialization) {
        formData.fields.add(MapEntry("specialization[]", item.toString()));
      }

      // Make the POST request
      Response response = ( await postHttp(Endpoints.medicalInfVerify(), formData));

      if (response.statusCode == 200) {
        final data = json.decode(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      print("Error during signup: $error");
      rethrow;
    }
  }
}
