import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';
import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';
import 'api.dart';

final class BookApiRx extends RxResponseInt<Map<String, dynamic>> {
  final api = BookApi.instance;

  BookApiRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> bookNow({
    required dynamic patient_id,
    required dynamic specialization_id,
    required dynamic patient_member_id,
    required dynamic coupon_code,
    required dynamic complaint,
    required dynamic pain_level,
    required dynamic consultation_date,
    required dynamic consultation_type,
    required dynamic payment_method,

  }) async {
    try {




      // Call the sign-in API
      Map<String, dynamic> data =
      await api.bookApi(
          specialization_id: specialization_id,
          coupon_code: coupon_code,
          complaint: complaint,
          pain_level: pain_level,
          consultation_date: consultation_date,
          consultation_type: consultation_type,
          payment_method: payment_method, patient_id: patient_id, patient_member_id: patient_member_id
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
    print(">>>>>>>>>>>>>>>>>>> here is the data ${data}");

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
