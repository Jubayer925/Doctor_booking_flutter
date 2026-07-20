import 'package:dio/dio.dart';
import 'package:weslley_brito/features/doctor/consultations/model/available_consultation_model.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

final class AvailableConsultationApi {
  static final AvailableConsultationApi _singleton = AvailableConsultationApi._internal();
  AvailableConsultationApi._internal();

  static AvailableConsultationApi get instance => _singleton;

  Future<AvailableConsultationModel> getConsultation() async {
    try {
      Response response = await getHttp(Endpoints.doctorAvailableConsultation());
      if (response.statusCode == 200) {
        final data =  AvailableConsultationModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
