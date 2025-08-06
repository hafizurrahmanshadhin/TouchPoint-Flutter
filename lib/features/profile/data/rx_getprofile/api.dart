import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:tbriggs/features/profile/model/profileModel.dart';
import 'package:tbriggs/networks/endpoints.dart';
import 'package:tbriggs/networks/exception_handler/data_source.dart';

import '../../../../../../networks/dio/dio.dart';

final class GetProfileApi {
  static final GetProfileApi _singleton = GetProfileApi._internal();
  GetProfileApi._internal();
  static GetProfileApi get instance => _singleton;

  Future<Profilemodel> getProfile() async {
    try {
      Response response = await getHttp(
        Endpoints.getProfile(),
      );

      if (response.statusCode == 200) {
        final data = Profilemodel.fromRawJson(json.encode(response.data));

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
