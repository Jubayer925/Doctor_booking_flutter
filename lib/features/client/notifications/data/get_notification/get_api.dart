import 'package:dio/dio.dart';
import 'package:weslley_brito/features/client/notifications/model/client_notification_model.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

final class GetClientNotificationApi {
  static final GetClientNotificationApi _singleton = GetClientNotificationApi._internal();
  GetClientNotificationApi._internal();

  static GetClientNotificationApi get instance => _singleton;

  Future<ClientNotificationModel> notify() async {
    try {
      Response response = await getHttp(Endpoints.clientNotification());
      if (response.statusCode == 200) {
        final data =  ClientNotificationModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
