import 'dart:convert';

class DoctorChatResponse {
  bool? success;
  List<DoctorChatModel>? data;

  DoctorChatResponse({this.success, this.data});

  factory DoctorChatResponse.fromRawJson(String str) =>
      DoctorChatResponse.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DoctorChatResponse.fromJson(Map<String, dynamic> json) =>
      DoctorChatResponse(
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<DoctorChatModel>.from(
            json["data"].map((x) => DoctorChatModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class DoctorChatModel {
  int? id;
  int? consultationId;
  DoctorSender? sender;
  SimpleUser? receiver;
  PatientInfo? patient;
  PatientMember? patientMember;
  String? content;
  String? file;
  String? fileType;
  bool? isRead;
  DateTime? createdAt;

  DoctorChatModel({
    this.id,
    this.consultationId,
    this.sender,
    this.receiver,
    this.patient,
    this.patientMember,
    this.content,
    this.file,
    this.fileType,
    this.isRead,
    this.createdAt,
  });

  factory DoctorChatModel.fromJson(Map<String, dynamic> json) =>
      DoctorChatModel(
        id: json["id"],
        consultationId: json["consultation_id"],
        sender: json["sender"] == null
            ? null
            : DoctorSender.fromJson(json["sender"]),
        receiver: json["receiver"] == null
            ? null
            : SimpleUser.fromJson(json["receiver"]),
        patient: json["patient"] == null
            ? null
            : PatientInfo.fromJson(json["patient"]),
        patientMember: _parsePatientMember(json["patient_member"]),
        content: json["content"],
        file: json["file"],
        fileType: json["file_type"],
        isRead: json["is_read"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
      );

  static PatientMember? _parsePatientMember(dynamic patientMemberData) {
    if (patientMemberData == null) {
      return null;
    }

    if (patientMemberData is List) {
      // Handle empty array case: []
      if (patientMemberData.isEmpty) {
        return null;
      }
      // If array has items, take the first one (adjust based on your API)
      if (patientMemberData.isNotEmpty && patientMemberData[0] is Map<String, dynamic>) {
        return PatientMember.fromJson(patientMemberData[0]);
      }
    } else if (patientMemberData is Map<String, dynamic>) {
      return PatientMember.fromJson(patientMemberData);
    }

    return null;
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "consultation_id": consultationId,
    "sender": sender?.toJson(),
    "receiver": receiver?.toJson(),
    "patient": patient?.toJson(),
    "patient_member": patientMember?.toJson(),
    "content": content,
    "file": file,
    "file_type": fileType,
    "is_read": isRead,
    "created_at": createdAt?.toIso8601String(),
  };
}

// ------------------------------------------------------------
// SENDER (Doctor)
// ------------------------------------------------------------
class DoctorSender {
  int? id;
  String? name;
  String? email;
  String? phoneNumber;
  String? crm;
  String? cpf;
  String? uf;
  String? profilePicture;
  List<Specialization>? specializations;

  DoctorSender({
    this.id,
    this.name,
    this.email,
    this.phoneNumber,
    this.crm,
    this.cpf,
    this.uf,
    this.profilePicture,
    this.specializations,
  });

  factory DoctorSender.fromJson(Map<String, dynamic> json) => DoctorSender(
    id: json["id"],
    name: json["name"],
    email: json["email"],
    phoneNumber: json["phone_number"],
    crm: json["crm"],
    cpf: json["cpf"],
    uf: json["uf"],
    profilePicture: json["profile_picture"],
    specializations: json["specializations"] == null
        ? []
        : List<Specialization>.from(
        json["specializations"].map((x) => Specialization.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "phone_number": phoneNumber,
    "crm": crm,
    "cpf": cpf,
    "uf": uf,
    "profile_picture": profilePicture,
    "specializations": specializations == null
        ? []
        : List<dynamic>.from(specializations!.map((x) => x.toJson())),
  };
}

class Specialization {
  int? id;
  String? name;

  Specialization({this.id, this.name});

  factory Specialization.fromJson(Map<String, dynamic> json) => Specialization(
    id: json["id"],
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
  };
}

// ------------------------------------------------------------
// RECEIVER (Simple User)
// ------------------------------------------------------------
class SimpleUser {
  int? id;
  String? name;
  String? email;
  String? phoneNumber;

  SimpleUser({
    this.id,
    this.name,
    this.email,
    this.phoneNumber,
  });

  factory SimpleUser.fromJson(Map<String, dynamic> json) => SimpleUser(
    id: json["id"],
    name: json["name"],
    email: json["email"],
    phoneNumber: json["phone_number"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "phone_number": phoneNumber,
  };
}

// ------------------------------------------------------------
// PATIENT
// ------------------------------------------------------------
class PatientInfo {
  int? id;
  String? name;
  String? email;
  String? phone;
  String? cpf;
  String? gender;
  String? profilePhoto;

  PatientInfo({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.cpf,
    this.gender,
    this.profilePhoto,
  });

  factory PatientInfo.fromJson(Map<String, dynamic> json) => PatientInfo(
    id: json["id"],
    name: json["name"],
    email: json["email"],
    phone: json["phone"],
    cpf: json["cpf"],
    gender: json["gender"],
    profilePhoto: json["profile_photo"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "phone": phone,
    "cpf": cpf,
    "gender": gender,
    "profile_photo": profilePhoto,
  };
}

// ------------------------------------------------------------
// PATIENT MEMBER
// ------------------------------------------------------------
class PatientMember {
  int? id;
  String? name;

  PatientMember({this.id, this.name});

  factory PatientMember.fromJson(Map<String, dynamic> json) => PatientMember(
    id: json["id"],
    name: json["name"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
  };
}