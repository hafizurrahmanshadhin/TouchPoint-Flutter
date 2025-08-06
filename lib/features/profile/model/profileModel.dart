import 'dart:convert';

class Profilemodel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  Profilemodel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  Profilemodel copyWith({
    bool? status,
    String? message,
    int? code,
    Data? data,
  }) =>
      Profilemodel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory Profilemodel.fromRawJson(String str) =>
      Profilemodel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Profilemodel.fromJson(Map<String, dynamic> json) => Profilemodel(
        status: json["status"],
        message: json["message"],
        code: json["code"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "code": code,
        "data": data?.toJson(),
      };
}

class Data {
  int? id;
  String? name;
  String? email;
  String? avatarUrl;
  String? badge;
  int? completedTouchPoint;
  int? upcomingTouchPoint;

  Data({
    this.id,
    this.name,
    this.email,
    this.avatarUrl,
    this.badge,
    this.completedTouchPoint,
    this.upcomingTouchPoint,
  });

  Data copyWith({
    int? id,
    String? name,
    String? email,
    String? avatarUrl,
    String? badge,
    int? completedTouchPoint,
    int? upcomingTouchPoint,
  }) =>
      Data(
        id: id ?? this.id,
        name: name ?? this.name,
        email: email ?? this.email,
        avatarUrl: avatarUrl ?? this.avatarUrl,
        badge: badge ?? this.badge,
        completedTouchPoint: completedTouchPoint ?? this.completedTouchPoint,
        upcomingTouchPoint: upcomingTouchPoint ?? this.upcomingTouchPoint,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        avatarUrl: json["avatar_url"],
        badge: json["badge"],
        completedTouchPoint: json["completed_touch_point"],
        upcomingTouchPoint: json["upcoming_touch_point"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "avatar_url": avatarUrl,
        "badge": badge,
        "completed_touch_point": completedTouchPoint,
        "upcoming_touch_point": upcomingTouchPoint,
      };
}
