import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:weslley_brito/networks/dio/dio.dart';
import 'package:weslley_brito/networks/endpoints.dart';
import 'package:weslley_brito/networks/exception_handler/data_source.dart';

import '../../../../../networks/models/MessageData.dart';

final class DoctorChatApi {
  static final DoctorChatApi _singleton = DoctorChatApi._internal();
  DoctorChatApi._internal();
  static DoctorChatApi get instance => _singleton;

  Future<Map<String, dynamic>> sendMessage(MessageData data) async {
    try {
      FormData formData = await data.toFormData();

      Response response = await postHttp(Endpoints.chatSendMessage(), formData);

      if (response.statusCode == 200) {
        final data = json.decode(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      print("Error during doctor profile creation: $error");
      rethrow;
    }
  }
}