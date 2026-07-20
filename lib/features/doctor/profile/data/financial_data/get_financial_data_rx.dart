import 'package:rxdart/rxdart.dart';
import 'package:weslley_brito/features/doctor/profile/data/financial_data/get_financial_data_api.dart';
import 'package:weslley_brito/networks/exception_handler/data_source.dart';
import 'package:weslley_brito/networks/rx_base.dart';

import '../../model_data/financial_model.dart';

final class GetFinancialInfoRx extends RxResponseInt<FinancialDetailModel> {
  final api = GetFinancialInfoApi.instance;

  GetFinancialInfoRx({required super.empty, required super.dataFetcher});

  ValueStream<FinancialDetailModel> get ProfileScreen => dataFetcher.stream;

  Future<void> getFinancialInfo() async {
    try {
      FinancialDetailModel allData = await api.financialInfo();
      handleSuccessWithReturn(allData);
    } catch (error) {
      handleErrorWithReturn(ErrorHandler.handle(error).failure);
    }
  }

  @override
  handleSuccessWithReturn(dynamic data) {
    dataFetcher.sink.add(data);
    return data;
  }
}
