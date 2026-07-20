import 'package:dio/dio.dart';
import 'package:weslley_brito/features/client/consultations/model/patient_consultation_model.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

final class GetPatientConsultationApi {
  static final GetPatientConsultationApi _singleton = GetPatientConsultationApi._internal();
  GetPatientConsultationApi._internal();

  static GetPatientConsultationApi get instance => _singleton;

  Future<PatientConsultationModel> getConsultation() async {
    try {
      Response response = await getHttp(Endpoints.patientConsultationDetail());
      if (response.statusCode == 200) {
        final data =  PatientConsultationModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
