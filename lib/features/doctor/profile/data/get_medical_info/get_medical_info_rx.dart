import 'package:rxdart/rxdart.dart';
import 'package:weslley_brito/features/doctor/profile/data/get_medical_info/get_medical_info_api.dart';
import 'package:weslley_brito/features/doctor/profile/model_data/get_medical_info.dart';
import 'package:weslley_brito/networks/exception_handler/data_source.dart';
import 'package:weslley_brito/networks/rx_base.dart';


final class GetMedicalInfoRx extends RxResponseInt<MedicalInfoModel> {
  final api = GetMedicalInfoApi.instance;

  GetMedicalInfoRx({required super.empty, required super.dataFetcher});

  ValueStream<MedicalInfoModel> get ProfileScreen => dataFetcher.stream;

  Future<void> getMedicalInfo() async {
    try {
      MedicalInfoModel allData = await api.medicalInfo();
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
