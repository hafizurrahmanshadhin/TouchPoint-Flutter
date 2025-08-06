import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:tbriggs/constants/app_constants.dart';
import 'package:tbriggs/helpers/di.dart';

import '../../../../networks/dio/dio.dart';
import '../../../../networks/endpoints.dart';
import '../../../../networks/exception_handler/data_source.dart';

final class PostDeviceTokenApi {
  static final PostDeviceTokenApi _singleton = PostDeviceTokenApi._internal();
  PostDeviceTokenApi._internal();
  static PostDeviceTokenApi get instance => _singleton;
  Future<Map> postDeviceToken() async {
    try {
      Map data = {
        'token': appData.read(kFCMToken),
        'device_id': appData.read(kKeyDeviceID),
      };
      Response response = await postHttp(
        Endpoints.deviceInfo(),
        data,
      );
      if (response.statusCode == 200) {
        Map data = json.decode(json.encode(response.data));
        return data;
      } else {
        // Handle non-200 status code errors
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // Handle generic errors
      throw ErrorHandler.handle(error).failure;
    }
  }
}
