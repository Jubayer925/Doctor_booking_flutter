import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:weslley_brito/features/doctor/pending_info/model/specialization_data_model.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';

import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';
import 'get_api.dart';

final class GetSpecializationDataApiRx extends RxResponseInt<SpecializationDataModel> {
  final api = GetSpecializationDataApi.instance;

  GetSpecializationDataApiRx({required super.empty, required super.dataFetcher});


  Future<SpecializationDataModel?> getSpecializationData() async {
    try {
      SpecializationDataModel data = await api.getSpecial();
      print("$data");
      return handleSuccessWithReturn(data);
    } catch (error) {
      return handleErrorWithReturn(error);
    }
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
