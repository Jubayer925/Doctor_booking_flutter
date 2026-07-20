import 'package:dio/dio.dart';
import 'package:weslley_brito/features/doctor/home/model/verification_status_model.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

final class GetVerificationStatusApi {
  static final GetVerificationStatusApi _singleton = GetVerificationStatusApi._internal();
  GetVerificationStatusApi._internal();

  static GetVerificationStatusApi get instance => _singleton;

  Future<VerificationStatusModel> getStatus() async {
    try {
      Response response = await getHttp(Endpoints.doctorVerificationStatus());
      if (response.statusCode == 200) {
        final data =  VerificationStatusModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
