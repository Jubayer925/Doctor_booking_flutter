import 'dart:convert';

class DoctorProfileDetailsModel {
  bool? success;
  Data? data;
  String? message;

  DoctorProfileDetailsModel({
    this.success,
    this.data,
    this.message,
  });

  factory DoctorProfileDetailsModel.fromRawJson(String str) => DoctorProfileDetailsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DoctorProfileDetailsModel.fromJson(Map<String, dynamic> json) => DoctorProfileDetailsModel(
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
  AccountInformation? accountInformation;
  PersonalInformation? personalInformation;
  LegalInformation? legalInformation;
  AddressInformation? addressInformation;
  MedicalInformation? medicalInformation;
  FinancialInformation? financialInformation;

  Data({
    this.accountInformation,
    this.personalInformation,
    this.legalInformation,
    this.addressInformation,
    this.medicalInformation,
    this.financialInformation,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    accountInformation: json["account_information"] == null ? null : AccountInformation.fromJson(json["account_information"]),
    personalInformation: json["personal_information"] == null ? null : PersonalInformation.fromJson(json["personal_information"]),
    legalInformation: json["legal_information"] == null ? null : LegalInformation.fromJson(json["legal_information"]),
    addressInformation: json["address_information"] == null ? null : AddressInformation.fromJson(json["address_information"]),
    medicalInformation: json["medical_information"] == null ? null : MedicalInformation.fromJson(json["medical_information"]),
    financialInformation: json["financial_information"] == null ? null : FinancialInformation.fromJson(json["financial_information"]),
  );

  Map<String, dynamic> toJson() => {
    "account_information": accountInformation?.toJson(),
    "personal_information": personalInformation?.toJson(),
    "legal_information": legalInformation?.toJson(),
    "address_information": addressInformation?.toJson(),
    "medical_information": medicalInformation?.toJson(),
    "financial_information": financialInformation?.toJson(),
  };
}

class AccountInformation {
  int? id;
  int? userId;
  String? userName;
  String? email;
  String? phoneNumber;
  String? profilePicture;

  AccountInformation({
    this.id,
    this.userId,
    this.userName,
    this.email,
    this.phoneNumber,
    this.profilePicture,
  });

  factory AccountInformation.fromRawJson(String str) => AccountInformation.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AccountInformation.fromJson(Map<String, dynamic> json) => AccountInformation(
    id: json["id"],
    userId: json["user_id"],
    userName: json["user_name"],
    email: json["email"],
    phoneNumber: json["phone_number"],
    profilePicture: json["profile_picture"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "user_name": userName,
    "email": email,
    "phone_number": phoneNumber,
    "profile_picture": profilePicture,
  };
}

class AddressInformation {
  String? zipcode;
  String? number;
  String? street;
  String? neighborhood;
  String? complement;
  String? city;
  String? state;

  AddressInformation({
    this.zipcode,
    this.number,
    this.street,
    this.neighborhood,
    this.complement,
    this.city,
    this.state,
  });

  factory AddressInformation.fromRawJson(String str) => AddressInformation.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AddressInformation.fromJson(Map<String, dynamic> json) => AddressInformation(
    zipcode: json["zipcode"],
    number: json["number"],
    street: json["street"],
    neighborhood: json["neighborhood"],
    complement: json["complement"],
    city: json["city"],
    state: json["state"],
  );

  Map<String, dynamic> toJson() => {
    "zipcode": zipcode,
    "number": number,
    "street": street,
    "neighborhood": neighborhood,
    "complement": complement,
    "city": city,
    "state": state,
  };
}

class FinancialInformation {
  String? cpfBank;
  String? bankName;
  String? accountType;
  String? accountNumber;
  String? dv;

  FinancialInformation({
    this.cpfBank,
    this.bankName,
    this.accountType,
    this.accountNumber,
    this.dv,
  });

  factory FinancialInformation.fromRawJson(String str) => FinancialInformation.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FinancialInformation.fromJson(Map<String, dynamic> json) => FinancialInformation(
    cpfBank: json["cpf_bank"],
    bankName: json["bank_name"],
    accountType: json["account_type"],
    accountNumber: json["account_number"],
    dv: json["dv"],
  );

  Map<String, dynamic> toJson() => {
    "cpf_bank": cpfBank,
    "bank_name": bankName,
    "account_type": accountType,
    "account_number": accountNumber,
    "dv": dv,
  };
}

class LegalInformation {
  String? monthlyIncome;
  String? annualIncomeCompany;
  String? companyPhone;
  String? companyName;

  LegalInformation({
    this.monthlyIncome,
    this.annualIncomeCompany,
    this.companyPhone,
    this.companyName,
  });

  factory LegalInformation.fromRawJson(String str) => LegalInformation.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LegalInformation.fromJson(Map<String, dynamic> json) => LegalInformation(
    monthlyIncome: json["monthly_income"],
    annualIncomeCompany: json["annual_income_company"],
    companyPhone: json["company_phone"],
    companyName: json["company_name"],
  );

  Map<String, dynamic> toJson() => {
    "monthly_income": monthlyIncome,
    "annual_income_company": annualIncomeCompany,
    "company_phone": companyPhone,
    "company_name": companyName,
  };
}

class MedicalInformation {
  String? crm;
  String? uf;
  String? specialization;
  String? presentationVideo;
  String? verificationStatus;
  dynamic verificationRejectionReason;

  MedicalInformation({
    this.crm,
    this.uf,
    this.specialization,
    this.presentationVideo,
    this.verificationStatus,
    this.verificationRejectionReason,
  });

  factory MedicalInformation.fromRawJson(String str) => MedicalInformation.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MedicalInformation.fromJson(Map<String, dynamic> json) => MedicalInformation(
    crm: json["crm"],
    uf: json["uf"],
    specialization: json["specialization"],
    presentationVideo: json["presentation_video"],
    verificationStatus: json["verification_status"],
    verificationRejectionReason: json["verification_rejection_reason"],
  );

  Map<String, dynamic> toJson() => {
    "crm": crm,
    "uf": uf,
    "specialization": specialization,
    "presentation_video": presentationVideo,
    "verification_status": verificationStatus,
    "verification_rejection_reason": verificationRejectionReason,
  };
}

class PersonalInformation {
  DateTime? dateOfBirth;
  String? cpf;
  String? gender;
  String? accountType;

  PersonalInformation({
    this.dateOfBirth,
    this.cpf,
    this.gender,
    this.accountType,
  });

  factory PersonalInformation.fromRawJson(String str) => PersonalInformation.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PersonalInformation.fromJson(Map<String, dynamic> json) => PersonalInformation(
    dateOfBirth: json["date_of_birth"] == null ? null : DateTime.parse(json["date_of_birth"]),
    cpf: json["cpf"],
    gender: json["gender"],
    accountType: json["account_type"],
  );

  Map<String, dynamic> toJson() => {
    "date_of_birth": "${dateOfBirth!.year.toString().padLeft(4, '0')}-${dateOfBirth!.month.toString().padLeft(2, '0')}-${dateOfBirth!.day.toString().padLeft(2, '0')}",
    "cpf": cpf,
    "gender": gender,
    "account_type": accountType,
  };
}
