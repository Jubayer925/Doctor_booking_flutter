import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:weslley_brito/features/client/consultations/model/patient_consultation_model.dart';
import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';
import 'get_api.dart';

final class GetPatientConsultationApiRx extends RxResponseInt<PatientConsultationModel> {
  final api = GetPatientConsultationApi.instance;

  GetPatientConsultationApiRx({required super.empty, required super.dataFetcher});


  Future<PatientConsultationModel?> getPatientConsultations() async {
    try {
      PatientConsultationModel data = await api.getConsultation();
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
