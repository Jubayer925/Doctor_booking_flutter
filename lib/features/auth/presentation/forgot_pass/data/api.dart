import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';



final class ForgotPasswordApi {

  static final  ForgotPasswordApi _singleton = ForgotPasswordApi._internal();

  ForgotPasswordApi._internal();

  static  ForgotPasswordApi get instance => _singleton;

  Future<Map<String, dynamic>> forgotPassApi({
    required String email,
   }) async {

    try {
      // Create the request data map
      Map<String, dynamic> data = {
        "email": email,
      };
      // Make the POST request
      Response response = ( await postHttp(Endpoints.forgotPassword(), data));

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
