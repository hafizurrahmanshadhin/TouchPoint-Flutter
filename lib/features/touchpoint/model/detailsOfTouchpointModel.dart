import 'dart:convert';

class DetailsoftouchpointModel {
    bool? status;
    String? message;
    int? code;
    Data? data;

    DetailsoftouchpointModel({
        this.status,
        this.message,
        this.code,
        this.data,
    });

    DetailsoftouchpointModel copyWith({
        bool? status,
        String? message,
        int? code,
        Data? data,
    }) => 
        DetailsoftouchpointModel(
            status: status ?? this.status,
            message: message ?? this.message,
            code: code ?? this.code,
            data: data ?? this.data,
        );

    factory DetailsoftouchpointModel.fromRawJson(String str) => DetailsoftouchpointModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory DetailsoftouchpointModel.fromJson(Map<String, dynamic> json) => DetailsoftouchpointModel(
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
    TouchPoint? touchPoint;
    List<History>? history;

    Data({
        this.touchPoint,
        this.history,
    });

    Data copyWith({
        TouchPoint? touchPoint,
        List<History>? history,
    }) => 
        Data(
            touchPoint: touchPoint ?? this.touchPoint,
            history: history ?? this.history,
        );

    factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        touchPoint: json["touch_point"] == null ? null : TouchPoint.fromJson(json["touch_point"]),
        history: json["history"] == null ? [] : List<History>.from(json["history"]!.map((x) => History.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "touch_point": touchPoint?.toJson(),
        "history": history == null ? [] : List<dynamic>.from(history!.map((x) => x.toJson())),
    };
}

class History {
    int? id;
    String? contactMethod;
    String? day;

    History({
        this.id,
        this.contactMethod,
        this.day,
    });

    History copyWith({
        int? id,
        String? contactMethod,
        String? day,
    }) => 
        History(
            id: id ?? this.id,
            contactMethod: contactMethod ?? this.contactMethod,
            day: day ?? this.day,
        );

    factory History.fromRawJson(String str) => History.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory History.fromJson(Map<String, dynamic> json) => History(
        id: json["id"],
        contactMethod: json["contact_method"],
        day: json["day"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "contact_method": contactMethod,
        "day": day,
    };
}

class TouchPoint {
    int? id;
    String? avatarUrl;
    String? name;
    String? phoneNumber;
    String? contactType;
    String? contactMethod;
    String? frequency;
    String? color;
    String? dateline;
    int? customDays;

    TouchPoint({
        this.id,
        this.avatarUrl,
        this.name,
        this.phoneNumber,
        this.contactType,
        this.contactMethod,
        this.frequency,
        this.color,
        this.dateline,
        this.customDays,
    });

    TouchPoint copyWith({
        int? id,
        String? avatarUrl,
        String? name,
        String? phoneNumber,
        String? contactType,
        String? contactMethod,
        String? frequency,
        String? color,
        String? dateline,
        int? customDays,
    }) => 
        TouchPoint(
            id: id ?? this.id,
            avatarUrl: avatarUrl ?? this.avatarUrl,
            name: name ?? this.name,
            phoneNumber: phoneNumber ?? this.phoneNumber,
            contactType: contactType ?? this.contactType,
            contactMethod: contactMethod ?? this.contactMethod,
            frequency: frequency ?? this.frequency,
            color: color ?? this.color,
            dateline: dateline ?? this.dateline,
            customDays: customDays ?? this.customDays,
        );

    factory TouchPoint.fromRawJson(String str) => TouchPoint.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory TouchPoint.fromJson(Map<String, dynamic> json) => TouchPoint(
        id: json["id"],
        avatarUrl: json["avatar_url"],
        name: json["name"],
        phoneNumber: json["phone_number"],
        contactType: json["contact_type"],
        contactMethod: json["contact_method"],
        frequency: json["frequency"],
        color: json["color"],
        dateline: json["dateline"],
        customDays: json["custom_days"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "avatar_url": avatarUrl,
        "name": name,
        "phone_number": phoneNumber,
        "contact_type": contactType,
        "contact_method": contactMethod,
        "frequency": frequency,
        "color": color,
        "dateline": dateline,
        "custom_days": customDays,
    };
}
