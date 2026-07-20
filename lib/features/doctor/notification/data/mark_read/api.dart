import 'dart:convert';
import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';



final class DoctorMarkReadApi {

  static final  DoctorMarkReadApi _singleton = DoctorMarkReadApi._internal();

  DoctorMarkReadApi._internal();

  static  DoctorMarkReadApi get instance => _singleton;

  Future<Map<String, dynamic>> markApi(dynamic id) async {

    try {
      // Create the request data map
      Map<String, dynamic> data = {

      };
      // Make the POST request
      Response response = ( await postHttp(Endpoints.notificationRead(id), data));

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
