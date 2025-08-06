import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:tbriggs/constants/colorLog.dart';
import 'package:tbriggs/features/add_touchpnt/model/addTouchpointResponseModel.dart';
import 'package:tbriggs/helpers/toast.dart';
import 'package:tbriggs/networks/endpoints.dart';
import 'package:tbriggs/networks/exception_handler/data_source.dart';
import '../../../../../networks/dio/dio.dart'; // This must include fixed postHttp()

final class AddtouchApi {
  static final AddtouchApi _singleton = AddtouchApi._internal();
  AddtouchApi._internal();
  static AddtouchApi get instance => _singleton;

  Future<AddTouchpointResponseModel> Addtouch({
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
      FormData data = FormData.fromMap({
        "name": name,
        "phone_number": phone_number,
        "contact_type": contact_type,
        "contact_method": contact_method,
        "touch_point_start_date": null,
        "touch_point_start_time": null,
        "frequency": frequency,
        "notes": notes,
      });

      // colorLog("touch_point_start_date");

      if (avatar != null && await File(avatar.path).exists()) {
        data.files.add(
          MapEntry(
            'avatar',
            await MultipartFile.fromFile(avatar.path),
          ),
        );
      }

      if (frequency.contains("Custom")) {
        int daysNumber =
            int.parse(RegExp(r'\d+').firstMatch(frequency)?.group(0) ?? '0');
        colorLog("$daysNumber", color: "green");
        colorLog("$frequency-----------------", color: "red");

        String udpatedFrequecy = frequency.split(' ').first.toLowerCase();

        data.fields.add(MapEntry("custom_days", daysNumber.toString()));
        data.fields.add(MapEntry("frequency", udpatedFrequecy));
      }

      Response response = await postHttp(Endpoints.addtouchpoint(), data);

      if (response.statusCode == 201) {
        final model =
            AddTouchpointResponseModel.fromRawJson(jsonEncode(response.data));
        log("Touch point created: $model");
        // ToastUtil.showShortToast("${model.message}");
        return model;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      log("Error adding touchpoint: $error");
      rethrow;
    }
  }
}
