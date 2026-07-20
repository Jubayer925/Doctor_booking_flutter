import 'package:dio/dio.dart';
import 'package:weslley_brito/features/doctor/wallet/model/transaction_model.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/exception_handler/data_source.dart';

final class TransactionHistoryApi {
  static final TransactionHistoryApi _singleton = TransactionHistoryApi._internal();
  TransactionHistoryApi._internal();

  static TransactionHistoryApi get instance => _singleton;

  Future<TransactionModel> getTransaction() async {
    try {
      Response response = await getHttp(Endpoints.transactionHistory());
      if (response.statusCode == 200) {
        final data =  TransactionModel.fromJson(response.data);
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
