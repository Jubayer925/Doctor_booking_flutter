import 'dart:convert';

class PatientConsultationModel {
  bool? success;
  ConsultationData? data;
  String? message;

  PatientConsultationModel({
    this.success,
    this.data,
    this.message,
  });

  factory PatientConsultationModel.fromRawJson(String str) =>
      PatientConsultationModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PatientConsultationModel.fromJson(Map<String, dynamic> json) =>
      PatientConsultationModel(
        success: json["success"],
        data: json["data"] == null
            ? null
            : ConsultationData.fromJson(json["data"]),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": data?.toJson(),
    "message": message,
  };
}

class ConsultationData {
  List<ConsultationRecord>? ongoing;
  List<ConsultationRecord>? closed;

  ConsultationData({
    this.ongoing,
    this.closed,
  });

  factory ConsultationData.fromRawJson(String str) =>
      ConsultationData.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ConsultationData.fromJson(Map<String, dynamic> json) =>
      ConsultationData(
        ongoing: json["ongoing"] == null
            ? []
            : List<ConsultationRecord>.from(
            json["ongoing"]!.map((x) => ConsultationRecord.fromJson(x))),
        closed: json["closed"] == null
            ? []
            : List<ConsultationRecord>.from(
            json["closed"]!.map((x) => ConsultationRecord.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "ongoing":
    ongoing == null ? [] : List<dynamic>.from(ongoing!.map((x) => x.toJson())),
    "closed":
    closed == null ? [] : List<dynamic>.from(closed!.map((x) => x.toJson())),
  };
}

class ConsultationRecord {
  int? consultationId;
  int? doctorId;
  String? doctorName;
  String? doctorImage;
  String? rating;
  String? crm;
  String? consultationDate;

  ConsultationRecord({
    this.consultationId,
    this.doctorId,
    this.doctorName,
    this.doctorImage,
    this.rating,
    this.crm,
    this.consultationDate,
  });

  factory ConsultationRecord.fromRawJson(String str) =>
      ConsultationRecord.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ConsultationRecord.fromJson(Map<String, dynamic> json) =>
      ConsultationRecord(
        consultationId: json["consultation_id"],
        doctorId: json["doctor_id"],
        doctorName: json["doctor_name"],
        doctorImage: json["doctor_image"],
        rating: json["rating"],
        crm: json["crm"],
        consultationDate: json["consultation_date"],
      );

  Map<String, dynamic> toJson() => {
    "consultation_id": consultationId,
    "doctor_id": doctorId,
    "doctor_name": doctorName,
    "doctor_image": doctorImage,
    "rating": rating,
    "crm": crm,
    "consultation_date": consultationDate,
  };
}
