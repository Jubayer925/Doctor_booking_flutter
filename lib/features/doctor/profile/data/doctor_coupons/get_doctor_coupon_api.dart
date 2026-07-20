import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:weslley_brito/networks/dio/dio.dart';
import 'package:weslley_brito/networks/endpoints.dart';
import 'package:weslley_brito/networks/exception_handler/data_source.dart';

import '../../model_data/get_doctor_coupon.dart';




class GetDoctorCouponApi {
  static final GetDoctorCouponApi _singleton = GetDoctorCouponApi._internal();
  GetDoctorCouponApi._internal();

  // Singleton getter
  static GetDoctorCouponApi get instance => _singleton;

  // Method to fetch profile data
  Future<DoctorCouponModel> doctorCoupon() async {
    try {
      Response response = await getHttp(
        Endpoints.doctorCoupons(),
      );

      // Check if the response is successful (HTTP 200)
      if (response.statusCode == 200) {
        Map<String, dynamic> data =
        json.decode(json.encode(response.data)); // Decode the response data
        // Parse the data into a ProfileModel and return it
        return DoctorCouponModel.fromJson(data);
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
