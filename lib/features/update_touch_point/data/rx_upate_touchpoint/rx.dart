import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';
import 'package:tbriggs/features/update_touch_point/data/rx_upate_touchpoint/api.dart';
import 'package:tbriggs/features/update_touch_point/model/update_touchpoint_model.dart';
import 'package:tbriggs/helpers/toast.dart';
import 'package:tbriggs/networks/rx_base.dart';

final class UpadateTouchPointRx extends RxResponseInt<UpdateTouchPointModel> {
  final api = UpdateTouchPointApi.instance;

  UpadateTouchPointRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> UpdatetouchPoint({
    required int id,
    required String name,
    required String phone_number,
    required String contact_type,
    required String contact_method,
    required String touch_point_start_date,
    // required String touch_point_start_time,
    required String frequency,
    required String? notes,
    int? custom_days,
    // required String avatar,
  }) async {
    try {
      dynamic datas = await api.UpdatetouchPoint(
          id: id,
          // avatar: avatar,
          name: name,
          contact_method: contact_method,
          contact_type: contact_type,
          // touch_point_start_time: touch_point_start_time,
          touch_point_start_date: touch_point_start_date,
          frequency: frequency,
          notes: notes,
          custom_days: custom_days,
          phone_number: phone_number);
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
