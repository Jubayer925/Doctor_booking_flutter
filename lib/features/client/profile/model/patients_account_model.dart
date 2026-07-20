class PatientAccountsModel {
  final bool? success;
  final PatientData? data;
  final String? message;

  PatientAccountsModel({
    this.success,
    this.data,
    this.message,
  });

  factory PatientAccountsModel.fromJson(Map<String, dynamic> json) {
    return PatientAccountsModel(
      success: json['success'],
      data: json['data'] != null ? PatientData.fromJson(json['data']) : null,
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data?.toJson(),
      'message': message,
    };
  }
}

class PatientData {
  final PatientAccount? myAccount;
  final List<PatientAccount>? familyMembers;

  PatientData({
    this.myAccount,
    this.familyMembers,
  });

  factory PatientData.fromJson(Map<String, dynamic> json) {
    return PatientData(
      myAccount: json['my_account'] != null
          ? PatientAccount.fromJson(json['my_account'])
          : null,
      familyMembers: json['family_members'] != null
          ? (json['family_members'] as List)
          .map((e) => PatientAccount.fromJson(e))
          .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'my_account': myAccount?.toJson(),
      'family_members': familyMembers?.map((e) => e.toJson()).toList(),
    };
  }
}

class PatientAccount {
  final int? id;
  final String? name;
  final String? relationship;
  final String? profilePhoto;

  PatientAccount({
    this.id,
    this.name,
    this.relationship,
    this.profilePhoto,
  });

  factory PatientAccount.fromJson(Map<String, dynamic> json) {
    return PatientAccount(
      id: json['id'],
      name: json['name'],
      relationship: json['relationship'],
      profilePhoto: json['profile_photo'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'relationship': relationship,
      'profile_photo': profilePhoto,
    };
  }
}
