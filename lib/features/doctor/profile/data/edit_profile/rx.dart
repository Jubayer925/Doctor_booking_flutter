import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:rxdart/streams.dart';
import '../../../../../helpers/toast.dart';
import '../../../../../networks/rx_base.dart';
import 'api.dart';

final class EditDoctorProfileApiRx extends RxResponseInt<Map<String, dynamic>> {
  final api = EditDoctorProfileApi.instance;

  EditDoctorProfileApiRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> editProfile({
    required String gender,
    required String cpf,
    required String date_of_birth,
    required String phone_number,
    required String email,
    required String name,
    required String zipcode,
    required String company_name,
    required String company_phone,
    required String annual_income_company,
    required String monthly_income,
    required String account_type,
    required String state,
    required String city,
    required String complement,
    required String neighborhood,
    required String street,
    required String number,
     XFile? profile_picture,

  }) async {
    try {
      // Call the sign-in API
      Map<String, dynamic> data =
      await api.editApi(
        gender: gender,
        cpf: cpf,
        date_of_birth: date_of_birth,
        phone_number: phone_number,
        email: email,
        name: name,
        zipcode: zipcode,
        company_name: company_name,
        company_phone: company_name,
        annual_income_company: annual_income_company,
        monthly_income: monthly_income,
        account_type: account_type,
        state: state,
        city: cpf,
        complement: complement,
        neighborhood: neighborhood,
        street: street,
        number: number,
          profile_picture: profile_picture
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
