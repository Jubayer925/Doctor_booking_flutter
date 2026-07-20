import 'dart:convert';
import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';



final class CheckCouponApi {

  static final  CheckCouponApi _singleton = CheckCouponApi._internal();

  CheckCouponApi._internal();

  static  CheckCouponApi get instance => _singleton;

  Future<Map<String, dynamic>> checkApi({
    required dynamic coupon_code,
    required dynamic specialization_id,
   }) async {

    try {
      // Create the request data map
      Map<String, dynamic> data = {
        "coupon_code": coupon_code,
        "specialization_id": specialization_id,
      };
      // Make the POST request
      Response response = ( await postHttp(Endpoints.checkCoupon(), data));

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
