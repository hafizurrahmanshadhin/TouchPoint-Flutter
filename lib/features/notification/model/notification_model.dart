import 'dart:convert';

class NotificationModel {
    bool? status;
    String? message;
    int? code;
    NotificationModelData? data;

    NotificationModel({
        this.status,
        this.message,
        this.code,
        this.data,
    });

    NotificationModel copyWith({
        bool? status,
        String? message,
        int? code,
        NotificationModelData? data,
    }) => 
        NotificationModel(
            status: status ?? this.status,
            message: message ?? this.message,
            code: code ?? this.code,
            data: data ?? this.data,
        );

    factory NotificationModel.fromRawJson(String str) => NotificationModel.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory NotificationModel.fromJson(Map<String, dynamic> json) => NotificationModel(
        status: json["status"],
        message: json["message"],
        code: json["code"],
        data: json["data"] == null ? null : NotificationModelData.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "code": code,
        "data": data?.toJson(),
    };
}

class NotificationModelData {
    List<Today>? today;
    List<Yesterday>? yesterday;
    List<dynamic>? earlier;

    NotificationModelData({
        this.today,
        this.yesterday,
        this.earlier,
    });

    NotificationModelData copyWith({
        List<Today>? today,
        List<Yesterday>? yesterday,
        List<dynamic>? earlier,
    }) => 
        NotificationModelData(
            today: today ?? this.today,
            yesterday: yesterday ?? this.yesterday,
            earlier: earlier ?? this.earlier,
        );

    factory NotificationModelData.fromRawJson(String str) => NotificationModelData.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory NotificationModelData.fromJson(Map<String, dynamic> json) => NotificationModelData(
        today: json["today"] == null ? [] : List<Today>.from(json["today"]!.map((x) => Today.fromJson(x))),
        yesterday: json["yesterday"] == null ? [] : List<Yesterday>.from(json["yesterday"]!.map((x) => Yesterday.fromJson(x))),
        earlier: json["earlier"] == null ? [] : List<dynamic>.from(json["earlier"]!.map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "today": today == null ? [] : List<dynamic>.from(today!.map((x) => x.toJson())),
        "yesterday": yesterday == null ? [] : List<dynamic>.from(yesterday!.map((x) => x.toJson())),
        "earlier": earlier == null ? [] : List<dynamic>.from(earlier!.map((x) => x)),
    };
}

class Today {
    String? title;
    String? message;
    String? time;
    String? type;
    TodayData? data;

    Today({
        this.title,
        this.message,
        this.time,
        this.type,
        this.data,
    });

    Today copyWith({
        String? title,
        String? message,
        String? time,
        String? type,
        TodayData? data,
    }) => 
        Today(
            title: title ?? this.title,
            message: message ?? this.message,
            time: time ?? this.time,
            type: type ?? this.type,
            data: data ?? this.data,
        );

    factory Today.fromRawJson(String str) => Today.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Today.fromJson(Map<String, dynamic> json) => Today(
        title: json["title"],
        message: json["message"],
        time: json["time"],
        type: json["type"],
        data: json["data"] == null ? null : TodayData.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "title": title,
        "message": message,
        "time": time,
        "type": type,
        "data": data?.toJson(),
    };
}

class TodayData {
    String? badge;
    int? touchPointId;

    TodayData({
        this.badge,
        this.touchPointId,
    });

    TodayData copyWith({
        String? badge,
        int? touchPointId,
    }) => 
        TodayData(
            badge: badge ?? this.badge,
            touchPointId: touchPointId ?? this.touchPointId,
        );

    factory TodayData.fromRawJson(String str) => TodayData.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory TodayData.fromJson(Map<String, dynamic> json) => TodayData(
        badge: json["badge"],
        touchPointId: json["touch_point_id"],
    );

    Map<String, dynamic> toJson() => {
        "badge": badge,
        "touch_point_id": touchPointId,
    };
}

class Yesterday {
    String? title;
    String? message;
    String? time;
    String? type;
    YesterdayData? data;

    Yesterday({
        this.title,
        this.message,
        this.time,
        this.type,
        this.data,
    });

    Yesterday copyWith({
        String? title,
        String? message,
        String? time,
        String? type,
        YesterdayData? data,
    }) => 
        Yesterday(
            title: title ?? this.title,
            message: message ?? this.message,
            time: time ?? this.time,
            type: type ?? this.type,
            data: data ?? this.data,
        );

    factory Yesterday.fromRawJson(String str) => Yesterday.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Yesterday.fromJson(Map<String, dynamic> json) => Yesterday(
        title: json["title"],
        message: json["message"],
        time: json["time"],
        type: json["type"],
        data: json["data"] == null ? null : YesterdayData.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "title": title,
        "message": message,
        "time": time,
        "type": type,
        "data": data?.toJson(),
    };
}

class YesterdayData {
    int? touchPointId;

    YesterdayData({
        this.touchPointId,
    });

    YesterdayData copyWith({
        int? touchPointId,
    }) => 
        YesterdayData(
            touchPointId: touchPointId ?? this.touchPointId,
        );

    factory YesterdayData.fromRawJson(String str) => YesterdayData.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory YesterdayData.fromJson(Map<String, dynamic> json) => YesterdayData(
        touchPointId: json["touch_point_id"],
    );

    Map<String, dynamic> toJson() => {
        "touch_point_id": touchPointId,
    };
}
