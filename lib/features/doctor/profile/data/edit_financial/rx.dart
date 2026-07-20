import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';
import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';
import 'api.dart';

final class EditFinancialApiRx extends RxResponseInt<Map<String, dynamic>> {
  final api = EditFinancialApi.instance;

  EditFinancialApiRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> editFinancial({
    required String current_dv,
    required String current_account_number,
    required String dv,
    required String account_number,
    required String account_type,
    required String bank_name,
    required String cpf_bank,

  }) async {
    try {
      // Call the sign-in API
      Map<String, dynamic> data =
      await api.editApi(
        current_dv: current_dv,
        current_account_number: current_dv,
        dv: dv,
        account_number: account_number,
        account_type: account_type,
        bank_name: bank_name,
        cpf_bank: cpf_bank
      );

      await handleSuccessWithReturn(data);

      return true;
    } catch (error) {
      // Handle error
      return await handleErrorWithReturn(error);
    }
  }

  @override
  handleSuccessWithReturn(Map<String, dynamic> data) {
    // Add the data to the stream
    dataFetcher.sink.add(data);

    return data;
  }

  @override
  handleErrorWithReturn(dynamic error) {
    // Handle API error using DioException
    if (error is DioException) {
      if (error.response!.statusCode == 400) {
        // Show error message from the response
        ToastUtil.showShortToast(error.response!.data["message"]);
      } else {
        // Show general message for other status codes
        ToastUtil.showShortToast(error.response!.data["message"]);
      }
    }
    // Log the error and add it to the stream
    log(error.toString());
    dataFetcher.sink.addError(error);

    return false;
  }
}
