import 'dart:io';

import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';
import 'package:tbriggs/features/add_touchpnt/data/rx_add/api.dart';
import 'package:tbriggs/features/add_touchpnt/model/addTouchpointResponseModel.dart';
import 'package:tbriggs/helpers/toast.dart';
import 'package:tbriggs/networks/rx_base.dart';

final class AddtouchRx extends RxResponseInt<AddTouchpointResponseModel> {
  final api = AddtouchApi.instance;

  AddtouchRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> Addtouch({
    required String name,
    required String phone_number,
    required String contact_type,
    required String contact_method,
    required String touch_point_start_date,
    required String touch_point_start_time,
    required String frequency,
    required String? notes,
    required File? avatar,
    int? custom_days,
  }) async {
    try {
      AddTouchpointResponseModel datas = await api.Addtouch(
          avatar: avatar,
          name: name,
          contact_method: contact_method,
          contact_type: contact_type,
          touch_point_start_time: touch_point_start_time,
          touch_point_start_date: touch_point_start_date,
          frequency: frequency,
          notes: notes,
          custom_days: custom_days,
          phone_number: phone_number);
      print("Touch point data::::::::::::::::::::::::::: $datas");
      handleSuccessWithReturn(datas);

      return true;
    } catch (error) {
      final result = handleErrorWithReturn(error);
      return result == "FREE_PLAN_LIMIT" ? false : true;
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException && error.response != null) {
      final message = error.response!.data["message"];
      final statusCode = error.response!.statusCode;

      // Check if it's a free plan limit error
      if (statusCode == 403 ||
          (message is String &&
              message.toLowerCase().contains('free plan limit'))) {
        ToastUtil.showShortToast(
            "Free plan limit reached. Please upgrade your plan.");
        return "FREE_PLAN_LIMIT";
      }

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
