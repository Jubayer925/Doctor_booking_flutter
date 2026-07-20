import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/exception_handler/data_source.dart';






final class AddFamilyMemberApi {

  static final  AddFamilyMemberApi _singleton = AddFamilyMemberApi._internal();

  AddFamilyMemberApi._internal();

  static  AddFamilyMemberApi get instance => _singleton;

  Future<Map<String, dynamic>> addMember({
    required dynamic gender,
    required XFile? profile_photo,
    required dynamic cpf,
    required dynamic relationship,
    required dynamic date_of_birth,
    required dynamic name,
   }) async {

    try {

      FormData data = FormData.fromMap({
        "gender": gender,
        "cpf": cpf,
        "relationship": relationship,
        "date_of_birth": date_of_birth,
        "name": name,
      });

      if (profile_photo != null && await File(profile_photo.path).exists()) {
        data.files.add(MapEntry('profile_photo', await MultipartFile.fromFile(profile_photo.path)));
      }
      // Make the POST request
      Response response = ( await postHttp(Endpoints.addFamily(), data));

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
