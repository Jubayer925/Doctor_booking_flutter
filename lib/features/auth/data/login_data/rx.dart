import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';
import '../../../../constants/app_constants.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/dio/dio.dart';
import '../../../../networks/rx_base.dart';
import 'api.dart';

final class LogInApiRx extends RxResponseInt<Map<String, dynamic>> {
  final api = LoginApi.instance;

  LogInApiRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> logIn({
    required String password,
    required dynamic email,

  }) async {
    try {
      // Call the sign-in API
      Map<String, dynamic> data =
      await api.logInApi(email: email, password: password);

      String token = data['access_token'];
      String id = data['data']['id'].toString();
      log(">>>>>>>>>>>>>>> login token is : $token");
      log(">>>>>>>>>>>>>>> login token is : $id");
      await handleSuccessWithReturn(data);

      return true;
    } catch (error) {
      // Handle error
      return await handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(Map<String, dynamic> data) {
    // Extract the token from the response
    String token = data['access_token'];
    String id = data['data']['id'].toString();

    // Save the token and login status using appData
    appData.write(kKeyAccessToken, token);
    appData.write(kKeyUserID, id);
    appData.write(kKeyIsLoggedIn, true);
    appData.write(kKeyProfileCreate, data['data']['profile_create']);

    // Update DioSingleton with the new token
    DioSingleton.instance.update(token);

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
