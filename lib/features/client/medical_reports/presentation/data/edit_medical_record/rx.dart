import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rxdart/streams.dart';
import '../../../../../../helpers/toast.dart';
import '../../../../../../networks/rx_base.dart';
import 'api.dart';

final class EditMedicalRecordApiRx extends RxResponseInt<Map<String, dynamic>> {
  final api = EditMedicalRecordApi.instance;

  EditMedicalRecordApiRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> editMedicalRecord({
    required dynamic patient_member_id,
    required XFile? file_path,
    required dynamic record_type,
    required dynamic record_date,
    required dynamic paramsId,

  }) async {
    try {
      // Call the sign-in API
      Map<String, dynamic> data =
      await api.editRecord(
        patient_member_id: patient_member_id,
        file_path: file_path,
        record_date: record_date,
        record_type: record_type,
        paramsId: paramsId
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
