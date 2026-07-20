import 'package:rxdart/rxdart.dart';
import 'package:weslley_brito/features/doctor/profile/data/doctor_profile_details_data/get_doctor_profile_details_api.dart';
import 'package:weslley_brito/features/doctor/profile/model_data/doctor_profile_details_model_data/doctor_profile_details_model.dart';
import 'package:weslley_brito/networks/exception_handler/data_source.dart';
import 'package:weslley_brito/networks/rx_base.dart';

final class GetDoctorProfileDetailsRx extends RxResponseInt<DoctorProfileDetailsModel> {
  final api = GetDoctorProfileDetailsApi.instance;

  GetDoctorProfileDetailsRx({required super.empty, required super.dataFetcher});

  ValueStream<DoctorProfileDetailsModel> get ProfileScreen => dataFetcher.stream;

  Future<void> doctorProfileScreenGetApi() async {
    try {
      DoctorProfileDetailsModel allData = await api.doctorProfileScreen();
      handleSuccessWithReturn(allData);
    } catch (error) {
      handleErrorWithReturn(ErrorHandler.handle(error).failure);
    }
  }

  @override
  handleSuccessWithReturn(dynamic data) {
    dataFetcher.sink.add(data);
    return data;
  }
}
