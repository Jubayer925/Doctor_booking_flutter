import 'dart:developer';
import 'package:dio/dio.dart';
import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';
import '../model/get_medical_reports_mode.dart';
import 'get_medical_report.dart';






final class GetMedicalReportsApiRx extends RxResponseInt<GetMedicalReportsModel> {
  final api = GetMedicalReportsApi.instance;

  GetMedicalReportsApiRx({required super.empty, required super.dataFetcher});


  Future<GetMedicalReportsModel?> getMedicalReports() async {
    try {
      GetMedicalReportsModel data = await api.getReports();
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
