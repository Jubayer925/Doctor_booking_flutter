import 'package:rxdart/rxdart.dart';
import 'package:weslley_brito/constants/app_constants.dart';
import 'package:weslley_brito/helpers/di.dart';
import 'package:weslley_brito/networks/exception_handler/data_source.dart';
import 'package:weslley_brito/networks/rx_base.dart';
import '../../model/GetChatModel.dart';
import 'get_doctor_chat_api.dart';


final class GetDoctorChatRx extends RxResponseInt<List<DoctorChatModel>> {
  final api = GetDoctorChatApi.instance;

  GetDoctorChatRx({required super.empty, required super.dataFetcher});


  ValueStream<List<DoctorChatModel>> get ProfileScreen => dataFetcher.stream;

  Future<List<DoctorChatModel>> getChatMessages(String id) async {

    try {
      List<DoctorChatModel> allData = await api.getChatMessages(id);
      handleSuccessWithReturn(allData);
      return allData;
    } catch (error) {
      handleErrorWithReturn(ErrorHandler.handle(error).failure);
      return [];
    }
  }

  @override
  handleSuccessWithReturn( List<DoctorChatModel> data) {

    print("++++++++++++++++ ${data.first.patient?.name}");

   appData.write(kKeyDoctorName, data.first.sender?.name.toString() ?? "");
   appData.write(kKeyDoctorCrm, data.first.sender?.crm.toString() ?? "");
   appData.write(kKeyDoctorUf, data.first.sender?.uf.toString() ?? "");
   appData.write(kKeyPatientName, data.first.patient?.name.toString() ?? "");
   appData.write(kKeyPatientCpf, data.first.patient?.cpf.toString() ?? "");
   appData.write(kKeyMedicalHistoryReqId, data.first.consultationId.toString() );

    print("++++++++++++++++ this is read value${appData.read(kKeyPatientName)}");




    dataFetcher.sink.add(data);
    return data;
  }
}