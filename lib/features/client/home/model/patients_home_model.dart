class PatientsHomeModel {
  final bool? success;
  final PatientsHomeData? data;
  final String? message;

  PatientsHomeModel({
    this.success,
    this.data,
    this.message,
  });

  factory PatientsHomeModel.fromJson(Map<String, dynamic> json) {
    return PatientsHomeModel(
      success: json['success'],
      data: json['data'] != null ? PatientsHomeData.fromJson(json['data']) : null,
      message: json['message'],
    );
  }
}

class PatientsHomeData {
  final num? activeDoctors;
  final num? specialistOnline;
  final num? yourConsultation;
  final CompleteRegistration? completeRegistration;
  final List<String>? allSpecialists;

  PatientsHomeData({
    this.activeDoctors,
    this.specialistOnline,
    this.yourConsultation,
    this.completeRegistration,
    this.allSpecialists,
  });

  factory PatientsHomeData.fromJson(Map<String, dynamic> json) {
    return PatientsHomeData(
      activeDoctors: json['active_doctors'],
      specialistOnline: json['specialist_online'],
      yourConsultation: json['your_consultation'],
      completeRegistration: json['complete_registration'] != null
          ? CompleteRegistration.fromJson(json['complete_registration'])
          : null,
      allSpecialists: json['all_specialists'] != null
          ? List<String>.from(json['all_specialists'])
          : [],
    );
  }
}

class CompleteRegistration {
  final num? percentage;
  final String? patientName;
  final String? profilePhoto;
  final List<StepMessage>? nextStep;
  final List<StepMessage>? complete;

  CompleteRegistration({
    this.percentage,
    this.patientName,
    this.profilePhoto,
    this.nextStep,
    this.complete,
  });

  factory CompleteRegistration.fromJson(Map<String, dynamic> json) {
    return CompleteRegistration(
      percentage: json['percentage'],
      patientName: json['patient_name'],
      profilePhoto: json['profile_photo'], // ✅ fixed
      nextStep: json['next_step'] != null
          ? List<StepMessage>.from(
          json['next_step'].map((x) => StepMessage.fromJson(x)))
          : [],
      complete: json['complete'] != null
          ? List<StepMessage>.from(
          json['complete'].map((x) => StepMessage.fromJson(x)))
          : [],
    );
  }
}

class StepMessage {
  final String? message;

  StepMessage({this.message});

  factory StepMessage.fromJson(Map<String, dynamic> json) {
    return StepMessage(
      message: json['message'],
    );
  }
}
