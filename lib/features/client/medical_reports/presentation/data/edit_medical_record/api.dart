import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/exception_handler/data_source.dart';


final class EditMedicalRecordApi {

  static final  EditMedicalRecordApi _singleton = EditMedicalRecordApi._internal();

  EditMedicalRecordApi._internal();

  static  EditMedicalRecordApi get instance => _singleton;

  Future<Map<String, dynamic>> editRecord({
    required dynamic patient_member_id,
    required XFile? file_path,
    required dynamic record_type,
    required dynamic record_date,
    required dynamic paramsId,
   }) async {

    try {

      FormData data = FormData.fromMap({
        "patient_member_id": patient_member_id,
        "record_type": record_type,
        "record_date": record_date,
        "paramsId": paramsId,
      });

      if (file_path != null && await File(file_path.path).exists()) {
        data.files.add(MapEntry('file_path', await MultipartFile.fromFile(file_path.path)));
      }
      // Make the POST request
      Response response = ( await postHttp(Endpoints.editMedicalRecord(paramsId), data));

      if (response.statusCode == 200) {
        final data = json.decode(json.encode(response.data));
        //ToastUtil.showShortToast(' verified Successfully');
        return data;

      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      print("Error during signup: $error");
      rethrow;
    }
  }
}
