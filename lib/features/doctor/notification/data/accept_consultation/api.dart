import 'dart:convert';
import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';



final class AcceptConsultationApi {

  static final  AcceptConsultationApi _singleton = AcceptConsultationApi._internal();

  AcceptConsultationApi._internal();

  static  AcceptConsultationApi get instance => _singleton;

  Future<Map<String, dynamic>> accept(dynamic id) async {

    try {
      // Create the request data map
      Map<String, dynamic> data = {

      };
      // Make the POST request
      Response response = ( await postHttp(Endpoints.acceptConsultation(id), data));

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
