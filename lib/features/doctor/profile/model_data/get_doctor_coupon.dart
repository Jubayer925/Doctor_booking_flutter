class DoctorCouponModel {
  final bool? success;
  final List<DoctorCouponData>? data;
  final String? message;

  DoctorCouponModel({
    this.success,
    this.data,
    this.message,
  });

  factory DoctorCouponModel.fromJson(Map<String, dynamic> json) {
    return DoctorCouponModel(
      success: json['success'],
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => DoctorCouponData.fromJson(e))
          .toList(),
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'data': data?.map((e) => e.toJson()).toList(),
    'message': message,
  };
}

class DoctorCouponData {
  final int? id;
  final String? code;
  final int? discountPercentage;
  final int? discountAmount;
  final int? doctorProfileId;
  final String? validFrom;
  final String? validTo;
  final int? usageLimit;
  final int? usedCount;
  final String? createdAt;
  final String? updatedAt;

  DoctorCouponData({
    this.id,
    this.code,
    this.discountPercentage,
    this.discountAmount,
    this.doctorProfileId,
    this.validFrom,
    this.validTo,
    this.usageLimit,
    this.usedCount,
    this.createdAt,
    this.updatedAt,
  });

  factory DoctorCouponData.fromJson(Map<String, dynamic> json) {
    return DoctorCouponData(
      id: json['id'],
      code: json['code'],
      discountPercentage: json['discount_percentage'],
      discountAmount: json['discount_amount'],
      doctorProfileId: json['doctor_profile_id'],
      validFrom: json['valid_from'],
      validTo: json['valid_to'],
      usageLimit: json['usage_limit'],
      usedCount: json['used_count'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'code': code,
    'discount_percentage': discountPercentage,
    'discount_amount': discountAmount,
    'doctor_profile_id': doctorProfileId,
    'valid_from': validFrom,
    'valid_to': validTo,
    'usage_limit': usageLimit,
    'used_count': usedCount,
    'created_at': createdAt,
    'updated_at': updatedAt,
  };
}
