import 'dart:convert';

class PatientsHistoryModel {
  bool? success;
  Data? data;
  String? message;

  PatientsHistoryModel({
    this.success,
    this.data,
    this.message,
  });

  factory PatientsHistoryModel.fromRawJson(String str) =>
      PatientsHistoryModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PatientsHistoryModel.fromJson(Map<String, dynamic> json) =>
      PatientsHistoryModel(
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
  AvailableConsultation? availableConsultation;
  PatientHistory? patientHistory;

  Data({
    this.availableConsultation,
    this.patientHistory,
  });

  factory Data.fromRawJson(String str) =>
      Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    availableConsultation: json["available_consultation"] == null
        ? null
        : AvailableConsultation.fromJson(json["available_consultation"]),
    patientHistory: json["patient_history"] == null
        ? null
        : PatientHistory.fromJson(json["patient_history"]),
  );

  Map<String, dynamic> toJson() => {
    "available_consultation": availableConsultation?.toJson(),
    "patient_history": patientHistory?.toJson(),
  };
}

class AvailableConsultation {
  int? totalConsultation;

  AvailableConsultation({
    this.totalConsultation,
  });

  factory AvailableConsultation.fromRawJson(String str) =>
      AvailableConsultation.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AvailableConsultation.fromJson(Map<String, dynamic> json) =>
      AvailableConsultation(
        totalConsultation: json["total_consultation"],
      );

  Map<String, dynamic> toJson() => {
    "total_consultation": totalConsultation,
  };
}

class PatientHistory {
  List<Completed>? inProgress;
  List<Completed>? monitoring;
  List<Completed>? completed;

  PatientHistory({
    this.inProgress,
    this.monitoring,
    this.completed,
  });

  factory PatientHistory.fromRawJson(String str) =>
      PatientHistory.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PatientHistory.fromJson(Map<String, dynamic> json) =>
      PatientHistory(
        inProgress: json["in_progress"] == null
            ? []
            : List<Completed>.from(
            json["in_progress"]!.map((x) => Completed.fromJson(x))),
        monitoring: json["monitoring"] == null
            ? []
            : List<Completed>.from(
            json["monitoring"]!.map((x) => Completed.fromJson(x))),
        completed: json["completed"] == null
            ? []
            : List<Completed>.from(
            json["completed"]!.map((x) => Completed.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "in_progress": inProgress == null
        ? []
        : List<dynamic>.from(inProgress!.map((x) => x.toJson())),
    "monitoring": monitoring == null
        ? []
        : List<dynamic>.from(monitoring!.map((x) => x.toJson())),
    "completed": completed == null
        ? []
        : List<dynamic>.from(completed!.map((x) => x.toJson())),
  };
}

class Completed {
  int? id;
  String? consultationDate;
  String? consultationStatus;
  bool? isFollowUp;
  String? complaint;
  Patient? patient;
  DoctorInfo? doctorInfo;

  Completed({
    this.id,
    this.consultationDate,
    this.consultationStatus,
    this.isFollowUp,
    this.complaint,
    this.patient,
    this.doctorInfo,
  });

  factory Completed.fromRawJson(String str) =>
      Completed.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Completed.fromJson(Map<String, dynamic> json) => Completed(
    id: json["id"],
    consultationDate: json["consultation_date"],
    consultationStatus: json["consultation_status"],
    isFollowUp: json["is_follow_up"],
    complaint: json["complaint"],
    patient:
    json["patient"] == null ? null : Patient.fromJson(json["patient"]),
    doctorInfo: json["doctor_info"] == null
        ? null
        : DoctorInfo.fromJson(json["doctor_info"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "consultation_date": consultationDate,
    "consultation_status": consultationStatus,
    "is_follow_up": isFollowUp,
    "complaint": complaint,
    "patient": patient?.toJson(),
    "doctor_info": doctorInfo?.toJson(),
  };
}

class DoctorInfo {
  int? id;
  String? specialization;
  String? timeLeft;
  String? amount;
  int? averageRating;

  DoctorInfo({
    this.id,
    this.specialization,
    this.timeLeft,
    this.amount,
    this.averageRating,
  });

  factory DoctorInfo.fromRawJson(String str) =>
      DoctorInfo.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DoctorInfo.fromJson(Map<String, dynamic> json) => DoctorInfo(
    id: json["id"],
    specialization: json["specialization"],
    timeLeft: json["time_left"],
    amount: json["amount"],
    averageRating: json["average_rating"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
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
  String? city;
  String? profilePhoto;

  Patient({
    this.id,
    this.name,
    this.age,
    this.city,
    this.profilePhoto,
  });

  factory Patient.fromRawJson(String str) =>
      Patient.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Patient.fromJson(Map<String, dynamic> json) => Patient(
    id: json["id"],
    name: json["name"],
    age: json["age"],
    city: json["city"],
    profilePhoto: json["profile_photo"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "age": age,
    "city": city,
    "profile_photo": profilePhoto,
  };
}
