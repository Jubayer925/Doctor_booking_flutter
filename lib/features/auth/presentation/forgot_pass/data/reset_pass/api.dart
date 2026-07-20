import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/exception_handler/data_source.dart';






final class ResetPasswordApi {

  static final  ResetPasswordApi _singleton = ResetPasswordApi._internal();

  ResetPasswordApi._internal();

  static  ResetPasswordApi get instance => _singleton;

  Future<Map<String, dynamic>> resetPassApi({
    required String email,
    required String password,
    required String password_confirmation,
    required String token,
   }) async {

    try {
      // Create the request data map
      Map<String, dynamic> data = {
        "email": email,
        "password_confirmation": password_confirmation,
        "password": password,
        "token": token,
      };
      // Make the POST request
      Response response = ( await postHttp(Endpoints.resetPassword(), data));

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
