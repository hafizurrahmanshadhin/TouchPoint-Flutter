import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:tbriggs/features/touchpoint/model/completed_touchpoint_Model.dart';
import 'package:tbriggs/networks/endpoints.dart';
import 'package:tbriggs/networks/exception_handler/data_source.dart';

import '../../../../../../networks/dio/dio.dart';

final class GetCompletedToupointApi {
  static final GetCompletedToupointApi _singleton =
      GetCompletedToupointApi._internal();
  GetCompletedToupointApi._internal();
  static GetCompletedToupointApi get instance => _singleton;

  Future<CompletedTouchPointModel> getCompletedTouchPoint() async {
    try {
      Response response = await getHttp(
        Endpoints.completedTouchPoint(),
      );
      if (response.statusCode == 200) {
        final data =
            CompletedTouchPointModel.fromRawJson(json.encode(response.data));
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
