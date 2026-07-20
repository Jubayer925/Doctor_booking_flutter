class SpecializationDataModel {
  bool? success;
  List<Data>? data;
  String? message;

  SpecializationDataModel({this.success, this.data, this.message});

  SpecializationDataModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = {};
    result['success'] = success;
    if (data != null) {
      result['data'] = data!.map((v) => v.toJson()).toList();
    }
    result['message'] = message;
    return result;
  }
}

class Data {
  int? id;
  String? name;
  num? price;
  String? image;

  Data({this.id, this.name, this.price, this.image});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    price = json['price'] is String ? num.tryParse(json['price']) : json['price'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> result = {};
    result['id'] = id;
    result['name'] = name;
    result['price'] = price;
    result['image'] = image;
    return result;
  }
}
