import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';



final class BookApi {

  static final  BookApi _singleton = BookApi._internal();

  BookApi._internal();

  static  BookApi get instance => _singleton;

  Future<Map<String, dynamic>> bookApi({
    required dynamic patient_id,
    required dynamic specialization_id,
    required dynamic patient_member_id,
    required dynamic coupon_code,
    required dynamic complaint,
    required dynamic pain_level,
    required dynamic consultation_date,
    required dynamic consultation_type,
    required dynamic payment_method,
   }) async {

    try {
      // Create the request data map
      Map<String, dynamic> data = {
        "patient_id": patient_id,
        "specialization_id": specialization_id,
        "patient_member_id": patient_member_id,
        "coupon_code": coupon_code,
        "complaint": complaint,
        "pain_level": pain_level,
        "consultation_date": consultation_date,
        "consultation_type": consultation_type,
        "payment_method": payment_method,
      };
      // Make the POST request
      Response response = ( await postHttp(Endpoints.book(), data));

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
