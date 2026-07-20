import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:weslley_brito/features/doctor/wallet/model/my_wallet_model.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';
import 'get_api.dart';

final class GetMyWalletRx extends RxResponseInt<MyWalletModel> {
  final api = GetMyWalletApi.instance;

  GetMyWalletRx({required super.empty, required super.dataFetcher});


  Future<MyWalletModel?> getMyWallet() async {
    try {
      MyWalletModel data = await api.getWallet();
      print("$data");
      dataFetcher.sink.add(data);
      return handleSuccessWithReturn(data);
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        ToastUtil.showShortToast(error.response!.data["message"]);
      } else if (error.response!.statusCode == 401) {
        NavigationService.navigateTo(Routes.loginScreen);
      }
      else {
        ToastUtil.showShortToast(error.response!.data["message"]);
      }
    }
    log(error.toString());
    dataFetcher.sink.addError(error);
    // throw error;
    return null;
  }
}
