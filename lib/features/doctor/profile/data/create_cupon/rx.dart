import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';
import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';
import 'api.dart';

final class CreateCouponApiRx extends RxResponseInt<Map<String, dynamic>> {
  final api = CreateCouponApi.instance;

  CreateCouponApiRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> createCouponCode({
    required String status,
    required String usage_limit,
    required String valid_to,
    required String valid_from,
    required String discount_amount,
    required String discount_percentage,
    required String code,

  }) async {
    try {
      // Call the sign-in API
      Map<String, dynamic> data =
      await api.couponApi(
          status: status,
        usage_limit: usage_limit,
        valid_from: valid_from,
        valid_to: valid_to,
        discount_amount: discount_amount,
        discount_percentage: discount_percentage,
        code: code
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
