import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart' as p_get;
import 'package:realtime_cab_booking_app/infrastructure/config/shared_pref.dart';
import 'package:realtime_cab_booking_app/infrastructure/navigation/routes.dart';

import '../app_exception/custom_http_exception.dart';
import 'api_constants.dart';
import 'interceptors/logging_interceptor.dart';

class DioClient {
  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: 60000, //30 secs
      receiveTimeout: 60000, //30 secs
    ),
  );

  var apiEndPoints = ApiConstants();
  var tag = 'ApiProvider';
  DioError? dioError;

  /// base interceptor
  DioClient.base({remoteBaseUrl, apiToken, type}) {
    _dio.options.baseUrl = remoteBaseUrl ?? ApiConstants.baseUrl;
    _dio.options.headers['content-type'] =
        type == null ? 'application/json' : 'multipart/form-data';
    if (apiToken != null && apiToken != '') {
      if (kDebugMode) {
        print('apiToken $apiToken');
      }
      _dio.options.headers['Authorization'] = 'Bearer $apiToken';
    }
    _dio.interceptors.addAll([
      LoggerInterceptor(),
      QueuedInterceptorsWrapper(
        onRequest: (RequestOptions options, handler) {
          return handler.next(options);
        },
        onResponse: (Response response, handler) {
          return handler.next(response);
        },
        onError: (DioError dioError, handler) async {
          this.dioError = dioError;
          if (dioError.response != null &&
              dioError.response!.statusCode == 401) {
            await removeUserToken(); // token clear
            p_get.Get.offAllNamed(Routes.splash);
            /*String? newAccessToken = await funUpdateTokeApi(_dio.options.baseUrl, apiToken, dioError.response!, handler);
            if(newAccessToken != null){
              this.dioError!.requestOptions.headers['Authorization'] = 'Bearer $newAccessToken';
              return handler.resolve(await _dio.fetch(this.dioError!.requestOptions));
            }
            else{
              return handler.next(dioError);
            }*/
            // PrefManager.clearPref();
            // p_get.Get.offAllNamed(Routes.intro);
          } else {
            return handler.next(dioError);
          }
        },
      ),
    ]);
  }

  /// Get Request
  Future funGetApi({required apiEndPoints, params}) async {
    Response? response;
    try {
      if (params == null) {
        response = await _dio.get(apiEndPoints);
      } else {
        response = await _dio.get(apiEndPoints, queryParameters: params);
      }
    } catch (error) {
      if (error is DioError) {
        response = error.response;
        // catchDioError();
      }
      // throw CustomHttpException(message: error.toString(), type: 'unknown');
    }
    return response?.data;
  }

  /// Post Request
  Future funPostApi({
    required String apiEndPoints,
    required Map<String, dynamic> params,
    File? imageFile, // Image file parameter
  }) async {
    Response? response;
    try {
      if (imageFile != null) {
        FormData formData = FormData.fromMap({
          ...params, // Add the other parameters here
          'profile_photo': await MultipartFile.fromFile(
            imageFile.path,
            filename: imageFile.uri.pathSegments.last,
          ),
        });
        debugPrint("FormData Content:");
        for (var field in formData.fields) {
          debugPrint("Field: ${field.key} = ${field.value}");
        }
        if (formData.files.isNotEmpty) {
          for (var file in formData.files) {
            debugPrint("File: ${file.key} -> ${file.value.filename}");
          }
        }

        // Send POST request with FormData
        response = await _dio.post(apiEndPoints, data: formData);
      } else {
        // If no image, send regular parameters
        response = await _dio.post(apiEndPoints, data: params);
      }
    } catch (error) {
      if (error is DioError) {
        response = error.response;
      }
    }
    return response?.data;
  }

  Future funPostApiNew({
    required String apiEndPoints,
    required dynamic params, // Changed from Map<String, dynamic> to dynamic
    File? imageFile,
  }) async {
    Response? response;
    try {
      if (imageFile != null) {
        FormData formData = FormData.fromMap({
          ...params is Map<String, dynamic> ? params : {}, // Handle both types
          'profile_photo': await MultipartFile.fromFile(
            imageFile.path,
            filename: imageFile.uri.pathSegments.last,
          ),
        });

        debugPrint("FormData Content:");
        for (var field in formData.fields) {
          debugPrint("Field: ${field.key} = ${field.value}");
        }
        if (formData.files.isNotEmpty) {
          for (var file in formData.files) {
            debugPrint("File: ${file.key} -> ${file.value.filename}");
          }
        }

        // Send POST request with FormData
        response = await _dio.post(apiEndPoints, data: formData);
      } else {
        // ✅ Now supports both List and Map
        response = await _dio.post(apiEndPoints, data: params);
      }
    } catch (error) {
      if (error is DioError) {
        response = error.response;
      }
    }
    return response?.data;
  }

  Future funPostApiImage({
    required String apiEndPoints,
    required File imageFile, // Only the image file is required
  }) async {
    Response? response;
    try {
      FormData formData = FormData.fromMap({
        'profile_photo': await MultipartFile.fromFile(
          imageFile.path,
          filename: imageFile.uri.pathSegments.last,
        ),
      });

      // Log FormData content for debugging
      debugPrint("Sending Image: ${formData.files.first.value.filename}");

      // Send POST request
      response = await _dio.post(apiEndPoints, data: formData);
      debugPrint("Response: ${response.data}");
    } catch (error) {
      if (error is DioError) {
        debugPrint("DioError: ${error.message}");
        debugPrint("Response Data: ${error.response?.data}");
        response = error.response;
      } else {
        debugPrint("Unexpected Error: $error");
      }
    }
    return response?.data;
  }

  Future funPostApiMultiImage({
    required Map<String, dynamic> params, // Text parameters
    required String apiEndPoints,
    required Map<String, File> imageFiles,
  }) async {
    Response? response;

    try {
      // Create FormData and add text parameters
      FormData formData = FormData.fromMap(params);

      // Add image files to FormData dynamically
      imageFiles.forEach((fieldName, imageFile) async {
        formData.files.add(
          MapEntry(
            fieldName,
            await MultipartFile.fromFile(
              imageFile.path,
              filename: imageFile.uri.pathSegments.last,
            ),
          ),
        );
      });

      // Debugging information
      debugPrint("Sending FormData: ${formData.fields}");
      debugPrint("Sending Images: ${formData.files}");

      // Send POST request
      response = await _dio.post(apiEndPoints, data: formData);

      // Log response for debugging
      debugPrint("Response: ${response.data}");
    } catch (error) {
      if (error is DioError) {
        debugPrint("DioError: ${error.message}");
        debugPrint("Response Data: ${error.response?.data}");
        response = error.response;
      } else {
        debugPrint("Unexpected Error: $error");
      }
    }

    return response?.data;
  }

  Future funPutApi({required String apiEndPoints, dynamic params}) async {
    Response? response;
    try {
      if (params == null) {
        response = await _dio.put(apiEndPoints);
      } else {
        response = await _dio.put(apiEndPoints, data: params);
      }
    } catch (error) {
      if (error is DioError) {
        response = error.response;
        // Handle DioError if needed, such as logging or showing error messages
      }
      // Optionally, you could throw a custom exception
      // throw CustomHttpException(message: error.toString(), type: 'unknown');
    }
    return response?.data;
  }

  /// Delete Request
  Future funDeleteApi({required apiEndPoints, params}) async {
    Response? response;
    try {
      if (params == null) {
        response = await _dio.delete(apiEndPoints);
      } else {
        response = await _dio.delete(apiEndPoints, queryParameters: params);
      }
    } catch (error) {
      if (error is DioError) {
        catchDioError();
      }
      throw CustomHttpException(message: error.toString(), type: 'unknown');
    }
    return response.data;
  }

  /// error handler
  catchDioError() {
    if (dioError!.type == DioErrorType.other &&
        (dioError!.error is SocketException ||
            dioError!.message.contains('SocketException'))) {
      throw CustomHttpException(message: 'no_internet'.tr, type: 'socketError');
    } else if (dioError!.type == DioErrorType.receiveTimeout ||
        dioError!.type == DioErrorType.connectTimeout) {
      throw CustomHttpException(
        message: 'connection_timed_out'.tr,
        type: 'connectionTimeout',
      );
    } else {
      throw CustomHttpException(
        message:
            dioError!.response!.data['message'] ??
            '${'error_occurred_with_code'.tr}: ${dioError!.response!.statusCode}',
        type: dioError!.response!.statusCode.toString(),
      );
    }
  }
}
