import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:tbriggs/features/home/model/TouchpointListModel.dart';
import 'package:tbriggs/networks/endpoints.dart';
import 'package:tbriggs/networks/exception_handler/data_source.dart';

import '../../../../../../networks/dio/dio.dart';

final class GetPersonalTouchpointApi {
  static final GetPersonalTouchpointApi _singleton =
      GetPersonalTouchpointApi._internal();
  GetPersonalTouchpointApi._internal();
  static GetPersonalTouchpointApi get instance => _singleton;

  Future<TouchpointListModel> getPersonalTouchPoint() async {
    try {
      Response response = await getHttp(
        Endpoints.touchpointPersonalList(),
      );

      if (response.statusCode == 200) {
        final data =
            TouchpointListModel.fromRawJson(json.encode(response.data));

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
