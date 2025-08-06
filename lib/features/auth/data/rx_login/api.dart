import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:tbriggs/features/auth/model/loginModel.dart';
import 'package:tbriggs/helpers/toast.dart';
import 'package:tbriggs/networks/endpoints.dart';
import 'package:tbriggs/networks/exception_handler/data_source.dart';

import '../../../../../networks/dio/dio.dart';

final class LogInApi {
  static final LogInApi _singleton = LogInApi._internal();
  LogInApi._internal();
  static LogInApi get instance => _singleton;

  Future<LoginModel> logIn({
    required String token,
    required String provider,
  }) async {
    try {
      Map data = {
        "token": token,
        "provider": Platform.isAndroid ? "google" : "apple",
      };

      Response response = await postHttp(Endpoints.logIn(), data);

      if (response.statusCode == 201) {
        final data = LoginModel.fromRawJson(json.encode(response.data));
        ToastUtil.showShortToast("${data.message}");
        return data;
      } else if (response.statusCode == 200) {
        final data = LoginModel.fromRawJson(json.encode(response.data));
        ToastUtil.showShortToast("${data.message}");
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
