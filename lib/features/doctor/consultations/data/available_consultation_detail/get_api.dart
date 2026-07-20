import 'package:dio/dio.dart';
import 'package:weslley_brito/features/doctor/consultations/model/consultation_detail_model.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

final class AvailableConsultationDetailApi {
  static final AvailableConsultationDetailApi _singleton = AvailableConsultationDetailApi._internal();
  AvailableConsultationDetailApi._internal();

  static AvailableConsultationDetailApi get instance => _singleton;

  Future<ConsultationDetailModel> getConsultationDetail(dynamic id) async {
    try {
      Response response = await getHttp(Endpoints.consultationDetails(id));
      if (response.statusCode == 200) {
        final data =  ConsultationDetailModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
