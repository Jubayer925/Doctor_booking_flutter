import 'package:dio/dio.dart';
import 'package:weslley_brito/features/doctor/notification/model/view_noti_detail_model.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

final class DoctorNotificationDetailApi {
  static final DoctorNotificationDetailApi _singleton = DoctorNotificationDetailApi._internal();
  DoctorNotificationDetailApi._internal();

  static DoctorNotificationDetailApi get instance => _singleton;

  Future<ViewNotificationDetailsModel> viewDetails(dynamic id) async {
    try {
      Response response = await getHttp(Endpoints.viewNotificationDetail(id));
      if (response.statusCode == 200) {
        final data =  ViewNotificationDetailsModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
