class MedicalInfoModel {
  bool? success;
  MedicalInfoData? data;
  String? message;

  MedicalInfoModel({this.success, this.data, this.message});

  MedicalInfoModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? MedicalInfoData.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    json['success'] = success;
    if (data != null) {
      json['data'] = data!.toJson();
    }
    json['message'] = message;
    return json;
  }
}

class MedicalInfoData {
  MedicalInformation? medicalInformation;

  MedicalInfoData({this.medicalInformation});

  MedicalInfoData.fromJson(Map<String, dynamic> json) {
    medicalInformation = json['medical_information'] != null
        ? MedicalInformation.fromJson(json['medical_information'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {};
    if (medicalInformation != null) {
      json['medical_information'] = medicalInformation!.toJson();
    }
    return json;
  }
}

class MedicalInformation {
  String? crm;
  String? uf;
  List<String>? specializations; // ✅ fixed to list
  String? presentationVideo;
  String? verificationStatus;
  String? verificationRejectionReason;

  MedicalInformation({
    this.crm,
    this.uf,
    this.specializations,
    this.presentationVideo,
    this.verificationStatus,
    this.verificationRejectionReason,
  });

  MedicalInformation.fromJson(Map<String, dynamic> json) {
    crm = json['crm'];
    uf = json['uf'];
    // ✅ parse list safely
    if (json['specializations'] != null) {
      specializations = List<String>.from(json['specializations']);
    }
    presentationVideo = json['presentation_video'];
    verificationStatus = json['verification_status'];
    verificationRejectionReason = json['verification_rejection_reason'];
  }

  Map<String, dynamic> toJson() {
    return {
      'crm': crm,
      'uf': uf,
      'specializations': specializations,
      'presentation_video': presentationVideo,
      'verification_status': verificationStatus,
      'verification_rejection_reason': verificationRejectionReason,
    };
  }
}
