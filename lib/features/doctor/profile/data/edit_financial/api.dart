import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';



final class EditFinancialApi {

  static final  EditFinancialApi _singleton = EditFinancialApi._internal();

  EditFinancialApi._internal();

  static  EditFinancialApi get instance => _singleton;

  Future<Map<String, dynamic>> editApi({
    required String current_dv,
    required String current_account_number,
    required String dv,
    required String account_number,
    required String account_type,
    required String bank_name,
    required String cpf_bank,

   }) async {

    try {
      // Create the request data map
      Map<String, dynamic> data = {
        "current_dv": current_dv,
        "current_account_number": current_account_number,
        "dv": dv,
        "account_number": account_number,
        "account_type": account_type,
        "bank_name": bank_name,
        "cpf_bank": cpf_bank,
      };
      // Make the POST request
      Response response = ( await postHttp(Endpoints.financialUpdate(), data));

      if (response.statusCode == 200) {
        final data = json.decode(json.encode(response.data));
        //ToastUtil.showShortToast(' verified Successfully');
        return data;

      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      print("Error during load data: $error");
      rethrow;
    }
  }
}
