// ignore_for_file: unnecessary_null_comparison
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tbriggs/constants/app_constants.dart';
import 'package:tbriggs/constants/colorLog.dart';
import 'package:tbriggs/helpers/di.dart';

class NotificationService {
  final _firebaseMesseging = FirebaseMessaging.instance;
  final _androidChannel = const AndroidNotificationChannel(
    'high_importance_channel',
    'High Importance Notifications',
    description: "This is notification description",
    importance: Importance.defaultImportance,
  );
  final _locaNotification = FlutterLocalNotificationsPlugin();
  void handleMessage(RemoteMessage? message) {
    if (message == null) return;
  }

  Future initLocalNotification() async {
    const ios = DarwinInitializationSettings();
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: android, iOS: ios);
    await _locaNotification.initialize(settings,
        onDidReceiveNotificationResponse: (NotificationResponse response) {
      if (response.payload == null || response.payload!.isEmpty) return;
      final message = RemoteMessage.fromMap(jsonDecode(response.payload!));
      handleMessage(message);
    });
    final platform = _locaNotification.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await platform?.createNotificationChannel(_androidChannel);
  }

  Future initPushNotification() async {
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
    FirebaseMessaging.instance.getInitialMessage().then(handleMessage);
    FirebaseMessaging.onMessageOpenedApp.listen(handleMessage);
    FirebaseMessaging.onBackgroundMessage(handlebackgreoundMessage);
    FirebaseMessaging.onMessage.listen((message) {
      final notification = message.notification;
      if (notification == null || _locaNotification == null) return;
      _locaNotification.show(
        notification.hashCode,
        notification.title,
        notification.body,
        NotificationDetails(
          android: AndroidNotificationDetails(
              _androidChannel.id, _androidChannel.name,
              channelDescription: _androidChannel.description,
              icon: '@mipmap/ic_launcher'),
        ),
        payload: jsonEncode(
          message.toMap(),
        ),
      );
    });
  }

  getDeviceId() async {
    final deviceInfo = DeviceInfoPlugin();
    if (Platform.isAndroid) {
      final androidInfo = await deviceInfo.androidInfo;
      return androidInfo.id; // Unique Android device ID
    } else if (Platform.isIOS) {
      final iosInfo = await deviceInfo.iosInfo;
      return iosInfo.identifierForVendor ?? "Unknown iOS Device ID";
    }
    return "Unknown Device ID";
  }

  Future<void> handlebackgreoundMessage(RemoteMessage message) async {
    log("Title ${message.notification?.title ?? ""}");
    log("Body ${message.notification?.body ?? ""}");
    log("data ${message.data}");
  }

  Future<void> requestPermissions() async {
    PermissionStatus locationStatus = await Permission.location.request();
    if (locationStatus.isGranted) {
      colorLog("Location permission granted");
    } else {
      colorLog("Location permission denied");
    }

    // Request notification permission
    PermissionStatus notificationStatus =
        await Permission.notification.request();
    if (notificationStatus.isGranted) {
      colorLog("Notification permission granted");
    } else {
      colorLog("Notification permission denied");
    }
  }

  Future<void> initNotification() async {
    await _firebaseMesseging.requestPermission();
    final fcmToken = await _firebaseMesseging.getToken();
    final deviceId = await getDeviceId();
    appData.write(kKeyDeviceID, deviceId);
    log("Token=====>>> $fcmToken");
    log("Device=====>>> $deviceId");
    initPushNotification();
    initLocalNotification();
    requestPermissions();
  }
}
