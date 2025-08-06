import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';
import 'package:tbriggs/features/profile/data/rx_activity_chart/api.dart';
import 'package:tbriggs/features/profile/model/ActivitychartModeldart';
import 'package:tbriggs/helpers/toast.dart';
import 'package:tbriggs/networks/rx_base.dart';

final class ActivitytouchpointchartRxObj
    extends RxResponseInt<ActivitychartModel> {
  final api = ActivitytouchpointchartApi.instance;

  ActivitytouchpointchartRxObj(
      {required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> Getchart() async {
    try {
      dynamic datas = await api.Getchart();
      handleSuccessWithReturn(datas);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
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
