import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';



final class ConsultationRattingApi {

  static final  ConsultationRattingApi _singleton = ConsultationRattingApi._internal();

  ConsultationRattingApi._internal();

  static  ConsultationRattingApi get instance => _singleton;

  Future<Map<String, dynamic>> ratting({
    required dynamic review,
    required dynamic rating,
    required dynamic consultation_id
  }) async {
    try {
      // Create the request data map
      Map<String, dynamic> data = {
        "consultation_id": consultation_id,
        "rating": rating,
        "review": review,

      };
      // Make the POST request
      Response response = ( await postHttp(Endpoints.consultationRatting(), data));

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
