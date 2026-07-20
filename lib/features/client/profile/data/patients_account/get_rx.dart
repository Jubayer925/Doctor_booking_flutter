import 'dart:developer';
import 'package:dio/dio.dart';

import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';
import '../../model/patients_account_model.dart';
import 'get_api.dart';







final class GetPatientAccountsApiRx extends RxResponseInt<PatientAccountsModel> {
  final api = GetPatientsAccountApi.instance;

  GetPatientAccountsApiRx({required super.empty, required super.dataFetcher});


  Future<PatientAccountsModel?> getPatientAccounts() async {
    try {
      PatientAccountsModel data = await api.getAccounts();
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
      } else {
        ToastUtil.showShortToast(error.response!.data["message"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    // throw error;
    return null;
  }
}
