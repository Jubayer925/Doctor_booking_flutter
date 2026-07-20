import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../helpers/all_routes.dart';
import '../../../../../helpers/navigation_service.dart';
import '../../../../../helpers/toast.dart';
import '../../../../../networks/models/MessageData.dart';
import '../../../../../networks/rx_base.dart';
import 'doctor_chat_api.dart';

class DoctorChatRx extends RxResponseInt<Map<String, dynamic>> {

  final api = DoctorChatApi.instance;

  DoctorChatRx({required super.empty, required super.dataFetcher});

  ValueStream get chatData => dataFetcher.stream;

  Future<bool> sendMessage(MessageData data) async {
    try {
      final res = await api.sendMessage(data);
      await handleSuccessWithReturn(res);
      return true;
    } catch (error) {
      return await handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(Map<String, dynamic> data) {
    dataFetcher.sink.add(data);
    return data;
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        ToastUtil.showShortToast(error.response!.data["message"]);
      } else if (error.response!.statusCode == 401) {
        NavigationService.navigateTo(Routes.loginScreen);
      }
      else {
        ToastUtil.showShortToast(error.response!.data["message"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    // throw error;
    return null;
  }
}