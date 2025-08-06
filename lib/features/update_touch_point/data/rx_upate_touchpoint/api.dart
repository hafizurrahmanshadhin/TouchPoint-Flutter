import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:tbriggs/constants/colorLog.dart';
import 'package:tbriggs/features/update_touch_point/model/update_touchpoint_model.dart';
import 'package:tbriggs/helpers/toast.dart';
import 'package:tbriggs/networks/endpoints.dart';
import 'package:tbriggs/networks/exception_handler/data_source.dart';

import '../../../../../networks/dio/dio.dart';

final class UpdateTouchPointApi {
  static final UpdateTouchPointApi _singleton = UpdateTouchPointApi._internal();
  UpdateTouchPointApi._internal();
  static UpdateTouchPointApi get instance => _singleton;

  Future<UpdateTouchPointModel> UpdatetouchPoint({
    int? id,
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
      FormData data = FormData.fromMap({
        "name": name,
        "phone_number": phone_number,
        "contact_type": contact_type,
        "contact_method": contact_method,
        "touch_point_start_date": touch_point_start_date,
        // "touch_point_start_time": touch_point_start_time,
        "frequency": frequency,
        "notes": notes,
        // "avatar": avatar,
      });

      if (frequency.contains("Custom")) {
        int daysNumber =
            int.parse(RegExp(r'\d+').firstMatch(frequency)?.group(0) ?? '0');
        colorLog("$daysNumber", color: "green");
        colorLog("$frequency-----------------", color: "red");

        String udpatedFrequecy = frequency.split(' ').first.toLowerCase();

        data.fields.add(MapEntry("custom_days", daysNumber.toString()));
        data.fields.add(MapEntry("frequency", udpatedFrequecy));
      }

      Response response = await postHttp(Endpoints.updaetTouchpoint(id!), data);

      if (response.statusCode == 200) {
        final data =
            UpdateTouchPointModel.fromRawJson(jsonEncode(response.data));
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
