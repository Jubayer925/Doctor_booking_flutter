import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:weslley_brito/features/doctor/profile/model_data/get_medical_info.dart';
import 'package:weslley_brito/networks/dio/dio.dart';
import 'package:weslley_brito/networks/endpoints.dart';
import 'package:weslley_brito/networks/exception_handler/data_source.dart';




class GetMedicalInfoApi {
  static final GetMedicalInfoApi _singleton = GetMedicalInfoApi._internal();
  GetMedicalInfoApi._internal();

  // Singleton getter
  static GetMedicalInfoApi get instance => _singleton;

  // Method to fetch profile data
  Future<MedicalInfoModel> medicalInfo() async {
    try {
      Response response = await getHttp(
        Endpoints.doctorMedicalDetails(),
      );

      // Check if the response is successful (HTTP 200)
      if (response.statusCode == 200) {
        Map<String, dynamic> data =
        json.decode(json.encode(response.data)); // Decode the response data
        // Parse the data into a ProfileModel and return it
        return MedicalInfoModel.fromJson(data);
      } else {
        // Handle non-200 status code errors, like 404, 500, etc.
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // Handle generic errors (like network failures, timeouts, etc.)
      throw ErrorHandler.handle(error).failure;
    }
  }
}
