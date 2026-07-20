import 'package:dio/dio.dart';
import 'package:weslley_brito/features/doctor/patients/model/patients_history_model.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

final class GetPatientHistoryApi {
  static final GetPatientHistoryApi _singleton = GetPatientHistoryApi._internal();
  GetPatientHistoryApi._internal();

  static GetPatientHistoryApi get instance => _singleton;

  Future<PatientsHistoryModel> getHistory() async {
    try {
      Response response = await getHttp(Endpoints.getPatientHistory());
      if (response.statusCode == 200) {
        final data =  PatientsHistoryModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
