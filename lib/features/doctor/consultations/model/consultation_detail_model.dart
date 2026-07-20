
class ConsultationDetailModel {
  bool? success;
  ConsultationData? data;
  String? message;

  ConsultationDetailModel({
    this.success,
    this.data,
    this.message,
  });

  factory ConsultationDetailModel.fromJson(Map<String, dynamic> json) =>
      ConsultationDetailModel(
        success: json["success"],
        data: json["data"] == null
            ? null
            : ConsultationData.fromJson(json["data"]),
        message: json["message"],
      );
}

class ConsultationData {
  int? id;
  int? totalConsultations;
  String? consultationDate;
  String? timeLeft;
  int? amount;
  String? complaint;
  String? specialization;
  String? specializationImage;
  PatientDetail? patient;
  DoctorInfo? doctorInfo;

  ConsultationData({
    this.id,
    this.totalConsultations,
    this.consultationDate,
    this.timeLeft,
    this.amount,
    this.complaint,
    this.specialization,
    this.specializationImage,
    this.patient,
    this.doctorInfo,
  });

  factory ConsultationData.fromJson(Map<String, dynamic> json) =>
      ConsultationData(
        id: json["id"],
        totalConsultations: json["total_consultations"],
        consultationDate: json["consultation_date"],
        timeLeft: json["timeLeft"],
        amount: json["amount"],
        complaint: json["complaint"],
        specialization: json["specialization"],
        specializationImage: json["specialization_image"],
        patient: json["patient"] == null
            ? null
            : PatientDetail.fromJson(json["patient"]),
        doctorInfo: json["doctor_info"] == null
            ? null
            : DoctorInfo.fromJson(json["doctor_info"]),
      );
}

class PatientDetail {
  int? id;
  String? name;
  String? age;
  String? profilePicture;
  List<MedicalRecord>? medicalRecords;

  PatientDetail({
    this.id,
    this.name,
    this.age,
    this.profilePicture,
    this.medicalRecords,
  });

  factory PatientDetail.fromJson(Map<String, dynamic> json) => PatientDetail(
    id: json["id"],
    name: json["name"],
    age: json["age"],
    profilePicture: json["profile_picture"],
    medicalRecords: json["medical_records"] == null
        ? []
        : List<MedicalRecord>.from(
        json["medical_records"]
            .map((x) => MedicalRecord.fromJson(x))),
  );
}

class MedicalRecord {
  int? id;
  String? type;
  String? date;
  String? fileUrl;

  MedicalRecord({
    this.id,
    this.type,
    this.date,
    this.fileUrl,
  });

  factory MedicalRecord.fromJson(Map<String, dynamic> json) => MedicalRecord(
    id: json["id"],
    type: json["type"],
    date: json["date"],
    fileUrl: json["file_url"],
  );
}

class DoctorInfo {
  int? id;
  String? doctorName;
  int? averageRating;

  DoctorInfo({
    this.id,
    this.doctorName,
    this.averageRating,
  });

  factory DoctorInfo.fromJson(Map<String, dynamic> json) => DoctorInfo(
    id: json["id"],
    doctorName: json["doctor_name"],
    averageRating: json["average_rating"],
  );
}
