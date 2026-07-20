class GetMedicalReportsModel {
  final bool? success;
  final List<MedicalReport>? data;
  final String? message;

  GetMedicalReportsModel({
    this.success,
    this.data,
    this.message,
  });

  factory GetMedicalReportsModel.fromJson(Map<String, dynamic> json) {
    return GetMedicalReportsModel(
      success: json['success'] as bool?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => MedicalReport.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String?,
    );
  }
}

class MedicalReport {
  final int? id;
  final String? name;
  final String? recordType;
  final String? recordDate;
  final int? patientMemberId;
  final int? patientId;
  final String? filePath;       // ✅ Added this field
  final String? profilePhoto;

  MedicalReport({
    this.id,
    this.name,
    this.recordType,
    this.recordDate,
    this.patientMemberId,
    this.patientId,
    this.filePath,              // ✅ Added this
    this.profilePhoto,
  });

  factory MedicalReport.fromJson(Map<String, dynamic> json) {
    return MedicalReport(
      id: json['id'] as int?,
      name: json['name'] as String?,
      recordType: json['record_type'] as String?,
      recordDate: json['record_date'] as String?,
      patientMemberId: json['patient_member_id'] as int?,
      patientId: json['patient_id'] as int?,
      filePath: json['file_path'] as String?,          // ✅ Added this
      profilePhoto: json['profile_photo'] as String?,
    );
  }
}
