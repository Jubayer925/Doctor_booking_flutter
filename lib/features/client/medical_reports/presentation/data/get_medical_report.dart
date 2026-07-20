import 'package:dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';
import '../model/get_medical_reports_mode.dart';

final class GetMedicalReportsApi {
  static final GetMedicalReportsApi _singleton = GetMedicalReportsApi._internal();
  GetMedicalReportsApi._internal();

  static GetMedicalReportsApi get instance => _singleton;

  Future<GetMedicalReportsModel> getReports() async {
    try {
      Response response = await getHttp(Endpoints.getMedicalRecord());
      if (response.statusCode == 200) {
        final data =  GetMedicalReportsModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
