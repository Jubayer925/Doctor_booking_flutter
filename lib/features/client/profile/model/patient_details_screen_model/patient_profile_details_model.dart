import 'dart:convert';

class PatientProfileDetailsModel {
  bool? success;
  Data? data;
  String? message;

  PatientProfileDetailsModel({
    this.success,
    this.data,
    this.message,
  });

  factory PatientProfileDetailsModel.fromRawJson(String str) => PatientProfileDetailsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PatientProfileDetailsModel.fromJson(Map<String, dynamic> json) => PatientProfileDetailsModel(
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
  UserInformation? userInformation;
  PersonalInformation? personalInformation;
  AddressInformation? addressInformation;
  FileUpload? fileUpload;

  Data({
    this.userInformation,
    this.personalInformation,
    this.addressInformation,
    this.fileUpload,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    userInformation: json["user_information"] == null ? null : UserInformation.fromJson(json["user_information"]),
    personalInformation: json["personal_information"] == null ? null : PersonalInformation.fromJson(json["personal_information"]),
    addressInformation: json["address_information"] == null ? null : AddressInformation.fromJson(json["address_information"]),
    fileUpload: json["file_upload"] == null ? null : FileUpload.fromJson(json["file_upload"]),
  );

  Map<String, dynamic> toJson() => {
    "user_information": userInformation?.toJson(),
    "personal_information": personalInformation?.toJson(),
    "address_information": addressInformation?.toJson(),
    "file_upload": fileUpload?.toJson(),
  };
}

class AddressInformation {
  String? zipcode;
  String? houseNumber;
  String? road;
  String? neighborhood;
  String? complement;
  String? city;
  String? state;

  AddressInformation({
    this.zipcode,
    this.houseNumber,
    this.road,
    this.neighborhood,
    this.complement,
    this.city,
    this.state,
  });

  factory AddressInformation.fromRawJson(String str) => AddressInformation.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AddressInformation.fromJson(Map<String, dynamic> json) => AddressInformation(
    zipcode: json["zipcode"],
    houseNumber: json["house_number"],
    road: json["road"],
    neighborhood: json["neighborhood"],
    complement: json["complement"],
    city: json["city"],
    state: json["state"],
  );

  Map<String, dynamic> toJson() => {
    "zipcode": zipcode,
    "house_number": houseNumber,
    "road": road,
    "neighborhood": neighborhood,
    "complement": complement,
    "city": city,
    "state": state,
  };
}

class FileUpload {
  dynamic profilePhoto;

  FileUpload({
    this.profilePhoto,
  });

  factory FileUpload.fromRawJson(String str) => FileUpload.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory FileUpload.fromJson(Map<String, dynamic> json) => FileUpload(
    profilePhoto: json["profile_photo"],
  );

  Map<String, dynamic> toJson() => {
    "profile_photo": profilePhoto,
  };
}

class PersonalInformation {
  String? dateOfBirth;
  String? cpf;
  String? gender;
  String? motherName;

  PersonalInformation({
    this.dateOfBirth,
    this.cpf,
    this.gender,
    this.motherName,
  });

  factory PersonalInformation.fromRawJson(String str) => PersonalInformation.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory PersonalInformation.fromJson(Map<String, dynamic> json) => PersonalInformation(
    dateOfBirth: json["date_of_birth"],
    cpf: json["cpf"],
    gender: json["gender"],
    motherName: json["mother_name"],
  );

  Map<String, dynamic> toJson() => {
    "date_of_birth": dateOfBirth,
    "cpf": cpf,
    "gender": gender,
    "mother_name": motherName,
  };
}

class UserInformation {
  String? name;
  String? email;
  String? phoneNumber;

  UserInformation({
    this.name,
    this.email,
    this.phoneNumber,
  });

  factory UserInformation.fromRawJson(String str) => UserInformation.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UserInformation.fromJson(Map<String, dynamic> json) => UserInformation(
    name: json["name"],
    email: json["email"],
    phoneNumber: json["phone_number"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "email": email,
    "phone_number": phoneNumber,
  };
}
