import 'dart:convert';

class TouchpointListModel {
    bool? status;
    String? message;
    int? code;
    User? user;
    List<Datum>? data;

    TouchpointListModel({
        this.status,
        this.message,
        this.code,
        this.user,
        this.data,
    });

    TouchpointListModel copyWith({
        bool? status,
        String? message,
        int? code,
        User? user,
        List<Datum>? data,
    }) => 
        TouchpointListModel(
            status: status ?? this.status,
            message: message ?? this.message,
            code: code ?? this.code,
            user: user ?? this.user,
            data: data ?? this.data,
        );

    factory TouchpointListModel.fromRawJson(String str) => TouchpointListModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory TouchpointListModel.fromJson(Map<String, dynamic> json) => TouchpointListModel(
        status: json["status"],
        message: json["message"],
        code: json["code"],
        user: json["user"] == null ? null : User.fromJson(json["user"]),
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "code": code,
        "user": user?.toJson(),
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}

class Datum {
    int? id;
    String? name;
    String? contactMethod;
    String? color;
    String? dateline;
    String? phoneNumber;

    Datum({
        this.id,
        this.name,
        this.contactMethod,
        this.color,
        this.dateline,
        this.phoneNumber,
    });

    Datum copyWith({
        int? id,
        String? name,
        String? contactMethod,
        String? color,
        String? dateline,
        String? phoneNumber,
    }) => 
        Datum(
            id: id ?? this.id,
            name: name ?? this.name,
            contactMethod: contactMethod ?? this.contactMethod,
            color: color ?? this.color,
            dateline: dateline ?? this.dateline,
            phoneNumber: phoneNumber ?? this.phoneNumber,
        );

    factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        name: json["name"],
        contactMethod: json["contact_method"],
        color: json["color"],
        dateline: json["dateline"],
        phoneNumber: json["phone_number"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "contact_method": contactMethod,
        "color": color,
        "dateline": dateline,
        "phone_number": phoneNumber,
    };
}

class User {
    int? id;
    String? name;
    String? avatar;
    String? subscriptionPlan;

    User({
        this.id,
        this.name,
        this.avatar,
        this.subscriptionPlan,
    });

    User copyWith({
        int? id,
        String? name,
        String? avatar,
        String? subscriptionPlan,
    }) => 
        User(
            id: id ?? this.id,
            name: name ?? this.name,
            avatar: avatar ?? this.avatar,
            subscriptionPlan: subscriptionPlan ?? this.subscriptionPlan,
        );

    factory User.fromRawJson(String str) => User.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        name: json["name"],
        avatar: json["avatar"],
        subscriptionPlan: json["subscription_plan"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "avatar": avatar,
        "subscription_plan": subscriptionPlan,
    };
}
