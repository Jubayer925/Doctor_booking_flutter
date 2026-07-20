import 'dart:convert';

import 'package:dio/dio.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';


final class SocialLoginApi {

  static final  SocialLoginApi _singleton = SocialLoginApi._internal();

  SocialLoginApi._internal();

  static  SocialLoginApi get instance => _singleton;

  Future<Map<String, dynamic>> socialLogInApi({ required String token,required String provider}) async {
    try {
      // Create the request data map
      Map<String, dynamic> data = {
        "token": token,
        "provider": provider,
      };
      // Make the POST request
      Response response = ( await postHttp(Endpoints.socialLogin(), data));

      if (response.statusCode == 200 || response.statusCode == 201) {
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
