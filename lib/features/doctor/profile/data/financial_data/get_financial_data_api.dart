import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:weslley_brito/features/doctor/profile/model_data/financial_model.dart';
import 'package:weslley_brito/networks/dio/dio.dart';
import 'package:weslley_brito/networks/endpoints.dart';
import 'package:weslley_brito/networks/exception_handler/data_source.dart';




class GetFinancialInfoApi {
  static final GetFinancialInfoApi _singleton = GetFinancialInfoApi._internal();
  GetFinancialInfoApi._internal();

  // Singleton getter
  static GetFinancialInfoApi get instance => _singleton;

  // Method to fetch profile data
  Future<FinancialDetailModel> financialInfo() async {
    try {
      Response response = await getHttp(
        Endpoints.financialDetails(),
      );

      // Check if the response is successful (HTTP 200)
      if (response.statusCode == 200) {
        Map<String, dynamic> data =
        json.decode(json.encode(response.data)); // Decode the response data
        // Parse the data into a ProfileModel and return it
        return FinancialDetailModel.fromJson(data);
      } else {
        // Handle non-200 status code errors, like 404, 500, etc.
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // Handle generic errors (like network failures, timeouts, etc.)
      throw ErrorHandler.handle(error).failure;
    }
  }
}
