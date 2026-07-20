import 'package:dio/dio.dart';
import 'package:weslley_brito/features/doctor/pending_info/model/specialization_data_model.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

final class GetSpecializationDataApi {
  static final GetSpecializationDataApi _singleton = GetSpecializationDataApi._internal();
  GetSpecializationDataApi._internal();

  static GetSpecializationDataApi get instance => _singleton;

  Future<SpecializationDataModel> getSpecial() async {
    try {
      Response response = await getHttp(Endpoints.getSpecialization());
      if (response.statusCode == 200) {
        final data =  SpecializationDataModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
