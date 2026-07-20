import 'dart:convert';

class AvailableConsultationModel {
  bool? success;
  List<Datum>? data;
  String? message;

  AvailableConsultationModel({
    this.success,
    this.data,
    this.message,
  });

  factory AvailableConsultationModel.fromRawJson(String str) => AvailableConsultationModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AvailableConsultationModel.fromJson(Map<String, dynamic> json) => AvailableConsultationModel(
    success: json["success"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "message": message,
  };
}

class Datum {
  int? id;
  String? consultationDate;
  String? complaint;
  Patient? patient;
  DoctorInfo? doctorInfo;

  Datum({
    this.id,
    this.consultationDate,
    this.complaint,
    this.patient,
    this.doctorInfo,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    consultationDate: json["consultation_date"],
    complaint: json["complaint"],
    patient: json["patient"] == null ? null : Patient.fromJson(json["patient"]),
    doctorInfo: json["doctor_info"] == null ? null : DoctorInfo.fromJson(json["doctor_info"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "consultation_date": consultationDate,
    "complaint": complaint,
    "patient": patient?.toJson(),
    "doctor_info": doctorInfo?.toJson(),
  };
}

class DoctorInfo {
  String? specialization;
  String? timeLeft;
  String? amount;
  int? averageRating;

  DoctorInfo({
    this.specialization,
    this.timeLeft,
    this.amount,
    this.averageRating,
  });

  factory DoctorInfo.fromRawJson(String str) => DoctorInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DoctorInfo.fromJson(Map<String, dynamic> json) => DoctorInfo(
    specialization: json["specialization"],
    timeLeft: json["time_left"],
    amount: json["amount"],
    averageRating: json["average_rating"],
  );

  Map<String, dynamic> toJson() => {
    "specialization": specialization,
    "time_left": timeLeft,
    "amount": amount,
    "average_rating": averageRating,
  };
}

class Patient {
  int? id;
  String? name;
  String? age;
  String? location;
  String? profilePhoto;

  Patient({
    this.id,
    this.name,
    this.age,
    this.location,
    this.profilePhoto,
  });

  factory Patient.fromRawJson(String str) => Patient.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Patient.fromJson(Map<String, dynamic> json) => Patient(
    id: json["id"],
    name: json["name"],
    age: json["age"],
    location: json["location"],
    profilePhoto: json["profile_photo"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "age": age,
    "location": location,
    "profile_photo": profilePhoto,
  };
}
