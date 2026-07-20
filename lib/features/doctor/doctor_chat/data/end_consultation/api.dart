import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';



final class EndConsultationApi {

  static final  EndConsultationApi _singleton = EndConsultationApi._internal();

  EndConsultationApi._internal();

  static  EndConsultationApi get instance => _singleton;

  Future<Map<String, dynamic>> end({
    required String follow_up_date,
    required String id
  }) async {
    try {
      // Create the request data map
      Map<String, dynamic> data = {
        "follow_up_date": follow_up_date,
      };
      // Make the POST request
      Response response = ( await postHttp(Endpoints.endConsultation(id), data));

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
