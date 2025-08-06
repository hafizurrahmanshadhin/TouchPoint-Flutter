import 'dart:convert';

class LoginModel {
  bool? status;
  String? message;
  int? code;
  String? tokenType;
  String? token;
  bool? isSubscribed;
  Data? data;

  LoginModel({
    this.status,
    this.message,
    this.code,
    this.tokenType,
    this.token,
    this.isSubscribed,
    this.data,
  });

  LoginModel copyWith({
    bool? status,
    String? message,
    int? code,
    String? tokenType,
    String? token,
    bool? isSubscribed,
    Data? data,
  }) =>
      LoginModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        tokenType: tokenType ?? this.tokenType,
        token: token ?? this.token,
        isSubscribed: isSubscribed ?? this.isSubscribed,
        data: data ?? this.data,
      );

  factory LoginModel.fromRawJson(String str) =>
      LoginModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
        status: json["status"],
        message: json["message"],
        code: json["code"],
        tokenType: json["token_type"],
        token: json["token"],
        isSubscribed: json["is_subscribed"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "code": code,
        "token_type": tokenType,
        "token": token,
        "is_subscribed": isSubscribed,
        "data": data?.toJson(),
      };
}

class Data {
  int? id;
  String? name;
  String? email;
  String? avatar;

  Data({
    this.id,
    this.name,
    this.email,
    this.avatar,
  });

  Data copyWith({
    int? id,
    String? name,
    String? email,
    String? avatar,
  }) =>
      Data(
        id: id ?? this.id,
        name: name ?? this.name,
        email: email ?? this.email,
        avatar: avatar ?? this.avatar,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        avatar: json["avatar"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "avatar": avatar,
      };
}
