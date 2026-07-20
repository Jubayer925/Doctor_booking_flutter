import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';



final class CreateCouponApi {

  static final  CreateCouponApi _singleton = CreateCouponApi._internal();

  CreateCouponApi._internal();

  static  CreateCouponApi get instance => _singleton;

  Future<Map<String, dynamic>> couponApi({
    required String status,
    required String usage_limit,
    required String valid_to,
    required String valid_from,
    required String discount_amount,
    required String discount_percentage,
    required String code,
  }) async {
    try {
      // Create the request data map
      Map<String, dynamic> data = {
        "status": status,
        "usage_limit": usage_limit,
        "valid_to": valid_to,
        "valid_from": valid_from,
        "discount_amount": discount_amount,
        "discount_percentage": discount_percentage,
        "code": code,
      };
      // Make the POST request
      Response response = ( await postHttp(Endpoints.createCoupons(), data));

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
