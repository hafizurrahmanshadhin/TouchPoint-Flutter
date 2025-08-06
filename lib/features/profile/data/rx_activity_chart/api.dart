import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:tbriggs/features/profile/model/ActivitychartModeldart';
import 'package:tbriggs/networks/endpoints.dart';
import 'package:tbriggs/networks/exception_handler/data_source.dart';

import '../../../../../networks/dio/dio.dart';

final class ActivitytouchpointchartApi {
  static final ActivitytouchpointchartApi _singleton =
      ActivitytouchpointchartApi._internal();
  ActivitytouchpointchartApi._internal();
  static ActivitytouchpointchartApi get instance => _singleton;

  Future<ActivitychartModel> Getchart() async {
    try {
      Response response = await getHttp(Endpoints.activitychart());

      if (response.statusCode == 200) {
        final data = ActivitychartModel.fromRawJson(jsonEncode(response.data));
        // ToastUtil.showShortToast("${data.message}");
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
