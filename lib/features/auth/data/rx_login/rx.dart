import 'dart:io';

import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';
import 'package:tbriggs/constants/app_constants.dart';
import 'package:tbriggs/constants/colorLog.dart';
import 'package:tbriggs/features/auth/data/rx_login/api.dart';
import 'package:tbriggs/features/auth/model/loginModel.dart';
import 'package:tbriggs/helpers/di.dart';
import 'package:tbriggs/helpers/toast.dart';
import 'package:tbriggs/networks/dio/dio.dart';
import 'package:tbriggs/networks/rx_base.dart';

final class LoginRx extends RxResponseInt<LoginModel> {
  final api = LogInApi.instance;

  LoginRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> logIn({
    required String token,
    String? provider,
  }) async {
    try {
      LoginModel data = await api.logIn(
        token: token,
        provider: Platform.isAndroid ? "google" : "apple",
      );
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  Future<LoginModel> handleSuccessWithReturn(LoginModel data) async {
    try {
      final loginModel = await data;
      final accessToken = await loginModel.token;
      final isSub = await loginModel.isSubscribed;

      // Use await for each write operation to ensure completion
      await appData.write(kKeyIsLoggedIn, true);
      await appData.write(kKeyAccessToken, accessToken);
      await appData.write(KKIsSub, isSub);

      // Read back the values after ensuring all writes are complete
      final storedToken = await appData.read(kKeyAccessToken);
      final storedIsSub = await appData.read(KKIsSub);

      // Debug logging

      colorLog(
        "--From the rx-----------isSub: $storedIsSub----------------------",
        color: "red",
      );

      // Update Dio instance with the new token
      DioSingleton.instance.update(storedToken ?? '');

      // Add to data fetcher
      dataFetcher.sink.add(loginModel);

      return loginModel;
    } catch (e) {
      colorLog(
        "----------------rom the rx---------Error in handleSuccessWithReturn: $e----------------------",
        color: "red",
      );
      rethrow;
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException && error.response != null) {
      final message = error.response!.data["message"];

      // If the message is a string, show it as a toast and return
      if (message is String) {
        ToastUtil.showShortToast(message);
        return message;
      }
    }

    // Default error message if no message found
    final defaultMessage = "Something went wrong";
    ToastUtil.showShortToast(defaultMessage);
    return defaultMessage;
  }
}
