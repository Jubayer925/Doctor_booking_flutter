import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';



final class WithdrawApi {

  static final  WithdrawApi _singleton = WithdrawApi._internal();

  WithdrawApi._internal();

  static  WithdrawApi get instance => _singleton;

  Future<Map<String, dynamic>> withdrawApi({

    required dynamic amount,
    required dynamic payment_method,
    required dynamic account_name,
    required dynamic account_number,
    required dynamic bank_name,

   }) async {

    try {
      // Create the request data map
      Map<String, dynamic> data = {
        "bank_name": bank_name,
        "amount": amount,
        "payment_method": payment_method,
        "account_name": account_name,
        "account_number": account_number,
      };
      // Make the POST request
      Response response = ( await postHttp(Endpoints.withdrawRequest(), data));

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
