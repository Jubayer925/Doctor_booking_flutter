import 'package:dio/dio.dart';
import 'package:weslley_brito/features/doctor/notification/model/doctor_notification_model.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

final class GetDoctorNotificationApi {
  static final GetDoctorNotificationApi _singleton = GetDoctorNotificationApi._internal();
  GetDoctorNotificationApi._internal();

  static GetDoctorNotificationApi get instance => _singleton;

  Future<DoctorNotificationModel> getNotify() async {
    try {
      Response response = await getHttp(Endpoints.doctorNotification());
      if (response.statusCode == 200) {
        final data =  DoctorNotificationModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
