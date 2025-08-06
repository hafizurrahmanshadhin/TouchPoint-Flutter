import 'dart:developer';

import 'package:rxdart/rxdart.dart';
import '../../../../networks/rx_base.dart';
import 'api.dart';

final class PostDeviceTokenRX extends RxResponseInt {
  final api = PostDeviceTokenApi.instance;

  PostDeviceTokenRX({required super.empty, required super.dataFetcher});

  ValueStream get getPostDeviceTokenRes => dataFetcher.stream;

  Future<void> postDeviceToken() async {
    try {

      Map resdata = await api.postDeviceToken();
      log('token added sucessfully');
      handleSuccessWithReturn(resdata);
    } catch (error) {
      log('token Faild sucessfully');
      handleErrorWithReturn(error);
    }
  }
}
