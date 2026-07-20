import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../../../../networks/dio/dio.dart';
import '../../../../../../networks/endpoints.dart';
import '../../../../../../networks/exception_handler/data_source.dart';






final class DeleteFamilyMemberApi {

  static final  DeleteFamilyMemberApi _singleton = DeleteFamilyMemberApi._internal();

  DeleteFamilyMemberApi._internal();

  static  DeleteFamilyMemberApi get instance => _singleton;

  Future<Map<String, dynamic>> deleteMember({
    required dynamic id,
   }) async {

    try {
      // Create the request data map
      Map<String, dynamic> data = {
        "id": id,
      };
      // Make the POST request
      Response response = ( await deleteHttp(Endpoints.deleteFamily(id), data));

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
