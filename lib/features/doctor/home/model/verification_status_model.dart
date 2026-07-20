class VerificationStatusModel {
  final bool? success;
  final VerificationStatusData? data;
  final String? message;

  VerificationStatusModel({
    this.success,
    this.data,
    this.message,
  });

  factory VerificationStatusModel.fromJson(Map<String, dynamic> json) {
    return VerificationStatusModel(
      success: json['success'],
      data: json['data'] != null
          ? VerificationStatusData.fromJson(json['data'])
          : null,
      message: json['message'],
    );
  }
}

class VerificationStatusData {
  final int? userId;
  final bool? isOnline;
  final String? userName;
  final String? profilePicture;
  final String? verificationStatus;
  final List<String>? pending;
  final List<String>? done;

  VerificationStatusData({
    this.userId,
    this.isOnline,
    this.userName,
    this.profilePicture,
    this.verificationStatus,
    this.pending,
    this.done,
  });

  factory VerificationStatusData.fromJson(Map<String, dynamic> json) {
    return VerificationStatusData(
      userId: json['user_id'],
      isOnline: json['is_online'],
      userName: json['user_name'],
      profilePicture: json['profile_picture'],
      verificationStatus: json['verification_status'],
      pending: json['pending'] != null
          ? List<String>.from(json['pending'])
          : [],
      done: json['done'] != null
          ? List<String>.from(json['done'])
          : [],
    );
  }
}
