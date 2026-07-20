import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:weslley_brito/features/doctor/profile/model_data/doctor_profile_details_model_data/doctor_profile_details_model.dart';
import 'package:weslley_brito/networks/dio/dio.dart';
import 'package:weslley_brito/networks/endpoints.dart';
import 'package:weslley_brito/networks/exception_handler/data_source.dart';




class GetDoctorProfileDetailsApi {
  static final GetDoctorProfileDetailsApi _singleton = GetDoctorProfileDetailsApi._internal();
  GetDoctorProfileDetailsApi._internal();

  // Singleton getter
  static GetDoctorProfileDetailsApi get instance => _singleton;

  // Method to fetch profile data
  Future<DoctorProfileDetailsModel> doctorProfileScreen() async {
    try {
      Response response = await getHttp(
        Endpoints.doctorProfileDetailsApi(),
      );

      // Check if the response is successful (HTTP 200)
      if (response.statusCode == 200) {
        Map<String, dynamic> data =
        json.decode(json.encode(response.data)); // Decode the response data
        // Parse the data into a ProfileModel and return it
        return DoctorProfileDetailsModel.fromJson(data);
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
