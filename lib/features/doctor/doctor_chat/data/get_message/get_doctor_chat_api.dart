import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:weslley_brito/networks/dio/dio.dart';
import 'package:weslley_brito/networks/endpoints.dart';
import 'package:weslley_brito/networks/exception_handler/data_source.dart';

import '../../model/GetChatModel.dart';

class GetDoctorChatApi {
  static final GetDoctorChatApi _singleton = GetDoctorChatApi._internal();

  GetDoctorChatApi._internal();

  // Singleton getter
  static GetDoctorChatApi get instance => _singleton;

  // Method to fetch profile data
  Future<List<DoctorChatModel>> getChatMessages(String id) async {
    try {
      Response response = await getHttp(Endpoints.chatGetMessages(id));

      // Check if the response is successful (HTTP 200)
      if (response.statusCode == 200) {
        Map<String, dynamic> result =
        json.decode(json.encode(response.data)); // Decode the response data
        print("result======> $result");
        List<dynamic> data = result['data'];
        // Parse the data into a ProfileModel and return it
        return data
            .map((e) => DoctorChatModel.fromJson(e))
            .toList()
            .reversed
            .toList();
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