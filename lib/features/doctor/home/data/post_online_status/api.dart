import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';



final class DoctorOnlineApi {

  static final  DoctorOnlineApi _singleton = DoctorOnlineApi._internal();

  DoctorOnlineApi._internal();

  static  DoctorOnlineApi get instance => _singleton;

  Future<Map<String, dynamic>> onlineStatus({dynamic is_online}) async {
    try {
      // Create the request data map
      Map<String, dynamic> data = {
        "is_online": is_online,
      };
      // Make the POST request
      Response response = ( await postHttp(Endpoints.doctorOnlineStatus(), data));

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
