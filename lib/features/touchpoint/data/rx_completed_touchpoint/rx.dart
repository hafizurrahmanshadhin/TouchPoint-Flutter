import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';
import 'package:tbriggs/features/touchpoint/data/rx_completed_touchpoint/api.dart';
import 'package:tbriggs/features/touchpoint/model/completed_touchpoint_Model.dart';
import 'package:tbriggs/helpers/toast.dart';
import 'package:tbriggs/networks/rx_base.dart';

final class GetcompletedtouchpointRx
    extends RxResponseInt<CompletedTouchPointModel> {
  final api = GetCompletedToupointApi.instance;

  GetcompletedtouchpointRx({required super.empty, required super.dataFetcher});

  ValueStream get getalltouchppointData => dataFetcher.stream;

  Future<bool> getCompletedTouchPoint() async {
    try {
      CompletedTouchPointModel data = await api.getCompletedTouchPoint();
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException && error.response != null) {
      final message = error.response!.data["message"];
      if (message is String) {
        ToastUtil.showShortToast(message);
        return message;
      }
    }

    final defaultMessage = "Something went wrong";
    ToastUtil.showShortToast(defaultMessage);
    return defaultMessage;
  }
}
