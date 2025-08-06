import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:tbriggs/features/notification/model/notification_model.dart';
import 'package:tbriggs/networks/endpoints.dart';
import 'package:tbriggs/networks/exception_handler/data_source.dart';

import '../../../../../../networks/dio/dio.dart';

final class GetNotificationApi {
  static final GetNotificationApi _singleton = GetNotificationApi._internal();
  GetNotificationApi._internal();
  static GetNotificationApi get instance => _singleton;

  Future<NotificationModel> getNotification() async {
    try {
      Response response = await getHttp(
        Endpoints.getNotification(),
      );

      if (response.statusCode == 200) {
        final data = NotificationModel.fromRawJson(json.encode(response.data));

        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // Handle generic errors
      rethrow;
    }
  }
}
