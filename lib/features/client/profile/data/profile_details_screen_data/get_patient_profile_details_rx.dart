import 'package:rxdart/rxdart.dart';
import 'package:weslley_brito/features/client/profile/data/profile_details_screen_data/get_patient_profile_details_api.dart';
import 'package:weslley_brito/features/client/profile/model/patient_details_screen_model/patient_profile_details_model.dart';
import 'package:weslley_brito/networks/exception_handler/data_source.dart';
import 'package:weslley_brito/networks/rx_base.dart';

final class GetPatientProfileDetailsRx extends RxResponseInt<PatientProfileDetailsModel> {
  final api = GetPatientProfileDetailsApi.instance;

  GetPatientProfileDetailsRx({required super.empty, required super.dataFetcher});

  ValueStream<PatientProfileDetailsModel> get ProfileScreen => dataFetcher.stream;

  Future<void> patientProfileScreenGetApi() async {
    try {
      PatientProfileDetailsModel allData = await api.patientProfileScreen();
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
