import 'package:rxdart/rxdart.dart';
import 'package:weslley_brito/features/doctor/profile/data/doctor_coupons/get_doctor_coupon_api.dart';
import 'package:weslley_brito/features/doctor/profile/model_data/get_doctor_coupon.dart';
import 'package:weslley_brito/networks/exception_handler/data_source.dart';
import 'package:weslley_brito/networks/rx_base.dart';

final class GetDoctorCouponRx extends RxResponseInt<DoctorCouponModel> {
  final api = GetDoctorCouponApi.instance;

  GetDoctorCouponRx({required super.empty, required super.dataFetcher});

  ValueStream<DoctorCouponModel> get ProfileScreen => dataFetcher.stream;

  Future<void> getDoctorCoupons() async {
    try {
      DoctorCouponModel allData = await api.doctorCoupon();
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
