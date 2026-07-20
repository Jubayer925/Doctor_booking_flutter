import 'package:dio/dio.dart';
import 'package:weslley_brito/features/client/profile/model/patients_account_model.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

final class GetPatientsAccountApi {
  static final GetPatientsAccountApi _singleton = GetPatientsAccountApi._internal();
  GetPatientsAccountApi._internal();

  static GetPatientsAccountApi get instance => _singleton;

  Future<PatientAccountsModel> getAccounts() async {
    try {
      Response response = await getHttp(Endpoints.patientsAccount());
      if (response.statusCode == 200) {
        final data =  PatientAccountsModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
