import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../../networks/endpoints.dart';
import '../../../../../networks/exception_handler/data_source.dart';



final class EditMedicalApi {

  static final  EditMedicalApi _singleton = EditMedicalApi._internal();

  EditMedicalApi._internal();

  static  EditMedicalApi get instance => _singleton;

  Future<Map<String, dynamic>> editApi({
    required XFile? video_path,
    required dynamic specialization,
    required String uf,
    required String crm,

   }) async {

    try {
      // Create the request data map
      FormData data = FormData.fromMap({
        "crm": crm,
        "uf": uf,
      });

      if (video_path != null && await File(video_path.path).exists()) {
        data.files.add(MapEntry('video_path', await MultipartFile.fromFile(video_path.path)));
      }

      for (var item in specialization) {
        data.fields.add(MapEntry("specializations[]", item.toString()));
      }
      // Make the POST request
      Response response = ( await postHttp(Endpoints.doctorMedicalUpdate(), data));

      if (response.statusCode == 200) {
        final data = json.decode(json.encode(response.data));
        //ToastUtil.showShortToast(' verified Successfully');
        return data;

      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      print("Error during load data: $error");
      rethrow;
    }
  }
}
