import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rxdart/streams.dart';
import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';
import 'api.dart';

final class EditMedicalApiRx extends RxResponseInt<Map<String, dynamic>> {
  final api = EditMedicalApi.instance;

  EditMedicalApiRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> editMedical({
    required XFile? video_path,
    required dynamic specialization,
    required String uf,
    required String crm,

  }) async {
    try {
      // Call the sign-in API
      Map<String, dynamic> data =
      await api.editApi(
        video_path: video_path,
        specialization: specialization,
        uf: uf,
        crm: crm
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
