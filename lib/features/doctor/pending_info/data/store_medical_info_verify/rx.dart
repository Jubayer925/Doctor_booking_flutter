import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';
import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';
import 'api.dart';

final class MedicalInfoVerifyApiRx extends RxResponseInt<Map<String, dynamic>> {
  final api = MedicalInfoVerifyApi.instance;

  MedicalInfoVerifyApiRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> medicalVerifyApi({
    required String state,
    required String city,
    required String complement,
    required String neighborhood,
    required String road_number,
    required String house_number,
    required String address,
    required String zipcode,
    required String current_dv,
    required String current_account_number,
    required String dv,
    required String account_number,
    required String account_type_bank,
    required String bank_name,
    required String cpf_bank,
    required dynamic specialization,
    required String uf,
    required String crm,
    required File? video_path

  }) async {
    try {
      // Call the sign-in API
      Map<String, dynamic> data =
      await api.verifyApi(
        state: state,
        city : city,
        complement : complement,
        neighborhood: neighborhood,
        road_number: road_number,
        house_number: house_number,
        address: address,
        zipcode: zipcode,
        current_dv: current_dv,
        current_account_number: current_account_number,
        dv : dv,
        account_number: account_number,
          account_type_bank: account_type_bank,
        bank_name: bank_name,
        cpf_bank: cpf_bank,
        specialization: specialization,
        uf: uf,
        crm: crm,
        video_path: video_path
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
