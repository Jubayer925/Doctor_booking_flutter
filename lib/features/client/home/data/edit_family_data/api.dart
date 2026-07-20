import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/exception_handler/data_source.dart';






final class EditFamilyMemberApi {

  static final  EditFamilyMemberApi _singleton = EditFamilyMemberApi._internal();

  EditFamilyMemberApi._internal();

  static  EditFamilyMemberApi get instance => _singleton;

  Future<Map<String, dynamic>> editMember({
    required dynamic gender,
    required XFile? profile_photo,
    required dynamic cpf,
    required dynamic relationship,
    required dynamic date_of_birth,
    required dynamic name,
    required dynamic paramsId,
   }) async {

    try {

      FormData data = FormData.fromMap({
        "gender": gender,
        "cpf": cpf,
        "relationship": relationship,
        "date_of_birth": date_of_birth,
        "name": name,
        "paramsId": paramsId,
      });

      if (profile_photo != null && await File(profile_photo.path).exists()) {
        data.files.add(MapEntry('profile_photo', await MultipartFile.fromFile(profile_photo.path)));
      }
      // Make the POST request
      Response response = ( await postHttp(Endpoints.editFamily(paramsId), data));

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
