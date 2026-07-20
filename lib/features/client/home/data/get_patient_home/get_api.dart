import 'package:dio/dio.dart';
import 'package:weslley_brito/features/client/home/model/patients_home_model.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

final class GetPatientHomeApi {
  static final GetPatientHomeApi _singleton = GetPatientHomeApi._internal();
  GetPatientHomeApi._internal();

  static GetPatientHomeApi get instance => _singleton;

  Future<PatientsHomeModel> getHome() async {
    try {
      Response response = await getHttp(Endpoints.patientsHome());
      if (response.statusCode == 200) {
        final data =  PatientsHomeModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
