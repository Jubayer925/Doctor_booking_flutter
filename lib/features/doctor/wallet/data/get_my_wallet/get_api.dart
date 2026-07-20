import 'package:dio/dio.dart';
import 'package:weslley_brito/features/doctor/wallet/model/my_wallet_model.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

final class GetMyWalletApi {
  static final GetMyWalletApi _singleton = GetMyWalletApi._internal();
  GetMyWalletApi._internal();

  static GetMyWalletApi get instance => _singleton;

  Future<MyWalletModel> getWallet() async {
    try {
      Response response = await getHttp(Endpoints.myWallet());
      if (response.statusCode == 200) {
        final data =  MyWalletModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
