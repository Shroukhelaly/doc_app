import 'package:doc_app/core/networking/api_result.dart';
import 'package:doc_app/core/networking/api_service.dart';
import 'package:doc_app/features/login/data/model/login_response.dart';

import '../../../../core/networking/api_error_handler.dart';
import '../model/login_request_body.dart';

class LoginRepo {

  final ApiService _apiService;

  LoginRepo(this._apiService);


  Future<ApiResult<LoginResponse>> login(
      LoginRequestBody loginRequestBody) async {
    try {
      final response = await _apiService.login(loginRequestBody);
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}