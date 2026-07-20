import 'dart:convert';

class ViewNotificationDetailsModel {
  bool? success;
  Data? data;
  String? message;

  ViewNotificationDetailsModel({
    this.success,
    this.data,
    this.message,
  });

  factory ViewNotificationDetailsModel.fromRawJson(String str) => ViewNotificationDetailsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ViewNotificationDetailsModel.fromJson(Map<String, dynamic> json) => ViewNotificationDetailsModel(
    success: json["success"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": data?.toJson(),
    "message": message,
  };
}

class Data {
  int? id;
  String? specialization;
  String? complaint;
  int? painLevel;
  DateTime? consultationDate;
  String? status;
  Patient? patient;
  dynamic doctor;
  dynamic assignAt;
  dynamic assignApplication;
  String? paymentStatus;
  String? feeAmount;
  String? finalAmount;

  Data({
    this.id,
    this.specialization,
    this.complaint,
    this.painLevel,
    this.consultationDate,
    this.status,
    this.patient,
    this.doctor,
    this.assignAt,
    this.assignApplication,
    this.paymentStatus,
    this.feeAmount,
    this.finalAmount,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    specialization: json["specialization"],
    complaint: json["complaint"],
    painLevel: json["pain_level"],
    consultationDate: json["consultation_date"] == null ? null : DateTime.parse(json["consultation_date"]),
    status: json["status"],
    patient: json["patient"] == null ? null : Patient.fromJson(json["patient"]),
    doctor: json["doctor"],
    assignAt: json["assign_at"],
    assignApplication: json["assign_application"],
    paymentStatus: json["payment_status"],
    feeAmount: json["fee_amount"],
    finalAmount: json["final_amount"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "specialization": specialization,
    "complaint": complaint,
    "pain_level": painLevel,
    "consultation_date": consultationDate?.toIso8601String(),
    "status": status,
    "patient": patient?.toJson(),
    "doctor": doctor,
    "assign_at": assignAt,
    "assign_application": assignApplication,
    "payment_status": paymentStatus,
    "fee_amount": feeAmount,
    "final_amount": finalAmount,
  };
}

class Patient {
  int? id;
  String? type;
  String? name;

  Patient({
    this.id,
    this.type,
    this.name,
  });

  factory Patient.fromRawJson(String str) => Patient.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Patient.fromJson(Map<String, dynamic> json) => Patient(
    id: json["id"],
    type: json["type"],
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "name": name,
  };
}
