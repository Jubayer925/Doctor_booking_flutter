import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/rx_base.dart';
import 'api.dart';

final class RegisterApiRx extends RxResponseInt<Map<String, dynamic>> {
  final api = RegisterApi.instance;

  RegisterApiRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> register({
    required String email,
    required String password,
    required String user_type,
    required String terms_and_conditions,
    required String phone_number,
    required String password_confirmation,
    required String name,

  }) async {
    try {
      // Call the sign-in API
      Map<String, dynamic> data =
      await api.registerApi(
          email: email,
          password: password,
          user_type: user_type,
        terms_and_conditions: terms_and_conditions,
        phone_number: phone_number,
        password_confirmation: password_confirmation,
        name: name
      );

      await handleSuccessWithReturn(data);

      return true;
    } catch (error) {
      // Handle error
      return await handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(Map<String, dynamic> data) {
    // Add the data to the stream
    dataFetcher.sink.add(data);

    return data;
  }

  @override
  handleErrorWithReturn(dynamic error) {
    // Handle API error using DioException
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        // Show error message from the response
        ToastUtil.showShortToast(error.response!.data["message"]);
      } else {
        // Show general message for other status codes
        ToastUtil.showShortToast(error.response!.data["message"]);
      }
    }
    // Log the error and add it to the stream
    log(error.toString());
    dataFetcher.sink.addError(error);

    return false;
  }
}
