import 'dart:convert';

import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';


final class VerifyEmailApi {

  static final  VerifyEmailApi _singleton = VerifyEmailApi._internal();

  VerifyEmailApi._internal();

  static  VerifyEmailApi get instance => _singleton;

  Future<Map<String, dynamic>> verifyEmailApi({
    required String email,
    required String otp,
  }) async {
    try {
      // Create the request data map
      Map<String, dynamic> data = {
        "email": email,
        "otp": otp,
      };
      // Make the POST request
      Response response = ( await postHttp(Endpoints.verifyEmail(), data));

      if (response.statusCode == 200) {
        final data = json.decode(json.encode(response.data));
        //ToastUtil.showShortToast(' verified Successfully');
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
