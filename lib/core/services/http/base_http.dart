// import 'dart:convert';

// import 'package:beatask_flutter/core/common/constants/constans.dart';
// import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
// import 'package:beatask_flutter/core/services/log/log.dart';
// import 'package:beatask_flutter/core/services/storage/storage.dart';
// import 'package:beatask_flutter/features/auth/data/models/user_model.dart';
// import 'package:dio/dio.dart';
// import 'package:get_storage/get_storage.dart';

// import 'base_interceptor.dart';

// final BaseHttp baseHttp = BaseHttp();
// class BaseHttp {
//   static final BaseHttp _service = BaseHttp._internal();
// Response? lastResponse; // Add this field to BaseHttp
//   factory BaseHttp() => _service;

//   BaseHttp._internal();

//   static const classTag = "BaseHTTP";

//   static GetStorage get apiCacheStorage => _storage;
//   static final GetStorage _storage = GetStorage('api_cache_container');

//   static bool isStorageReady = false;
//   static const _tokenStorageKey = "authentication_token";
//   static const _tokenNotFoundKey = "TOKEN_DELETED";
//   static const _authDataStorageKey = "authentication_data";

//   static _initializeStorage() async {
//     isStorageReady = false;
//     try {
//       await GetStorage.init('api_cache_container').then((r) => (r) {
//             isStorageReady = true;
//           });
//     } catch (e) {
//       kLog("error in api cache initialization..",
//           logStatus: LogStatus.ERROR, tag: classTag);
//     }
//   }

//   static String baseURL = Constants.env.apiUrl();

//   static int maxRedirects = 3;
//   static final Dio _dio = Dio(
//     BaseOptions(
//       baseUrl: baseURL,
//       maxRedirects: maxRedirects,
//       receiveDataWhenStatusError: true,
//       validateStatus: (status) => status! <= 500,
//     ),
//   );

//   static initializeAPIServices() async {
//     await _initializeStorage();
//     await _interceptorsInitialization();
//   }

//   static appendInterceptor(InterceptorsWrapper interceptor) =>
//       _dio.interceptors.add(interceptor);

//   static _interceptorsInitialization() {
//     _dio.interceptors.add(BaseInterceptor());
//   }

//   static storeToken(String token) async {
//     try {
//       await _storage.write(_tokenStorageKey, token);
//     } catch (e) {
//       kLog("Error storing token!", tag: classTag, logStatus: LogStatus.ERROR);
//     }
//   }

//   static String? getToken() {
//     try {
//       if (StorageService.hasData(StorageKeys.user)) {
//         return UserModel.fromJson((StorageService.getValue(StorageKeys.user)))
//             .accessToken;
//       }
//     } catch (e) {
//       print('token error$e');
//       kLog("error getting token!", tag: classTag, logStatus: LogStatus.ERROR);
//     }
//     return null;
//   }

//   /// Clears the [apiCacheStorage] and clears the Stored Token.
//   ///
//   static clearCacheStorage() async {
//     await _storage.write(_tokenStorageKey, _tokenNotFoundKey);
//     await _storage.erase();
//   }

//   ///Store authentication data in [apiCacheStorage].
//   static storeAuthData(Map<String, dynamic>? data) {
//     try {
//       _storage.write(_authDataStorageKey, data);
//     } catch (e) {
//       kLog("Error storing auth data!",
//           tag: classTag, logStatus: LogStatus.ERROR);
//     }
//   }

//   ///Get authentication data in [apiCacheStorage].
//   static getAuthData() {
//     try {
//       return _storage.read(_authDataStorageKey);
//     } catch (e) {
//       kLog("Error getting auth data!",
//           tag: classTag, logStatus: LogStatus.ERROR);
//     }
//     return null;
//   }

//   Future<T?> get<T>({
//     required String endPointURL,
//     Map<String, dynamic>? queryParameters,
//     Map<String, dynamic>? header,
//     bool addToCache = true,

//   }) async {
//     Response response = await _dio.get(endPointURL,

//         options: Options(headers: header), queryParameters: queryParameters);
//     if (response.statusCode == 200) {
//       if (addToCache) _storage.write(endPointURL, response.data);
//       return response.data;
//     } else {
//       return null;
//     }
//   }

//   Future<T?> post<T>({
//     required String endPointURL,
//     dynamic data,
//     Map<String, dynamic>? header,
//     bool addToCache = true,
//   }) async {
//     try {
//       final headers = Map<String, dynamic>.from(header ?? {});

//       if (data is FormData) {
//         headers['Content-Type'] = 'multipart/form-data';
//       } else {
//         headers['Content-Type'] = 'application/json';
//       }

//       final token = getToken();
//       if (token != null) {
//         headers['Authorization'] = 'Bearer $token';
//       }

//       Response response = await _dio.post(
//         endPointURL,
//         data: data,
//         options: Options(
//           headers: headers,
//           validateStatus: (status) => status! < 500,
//         ),
//         onSendProgress: (sent, total) {
//           if (total != -1) {
//             kLog(
//                 'Upload progress: ${(sent / total * 100).toStringAsFixed(0)}%');
//           }
//         },
//       );

//       return response.data as T;
//     } on DioException catch (e) {
//       kLog('POST error to $endPointURL: ${e.message}');
//       rethrow;
//     }
//   }
// }

import 'dart:convert';

import 'package:beatask_flutter/core/common/constants/constans.dart';
import 'package:beatask_flutter/core/common/constants/storage_keys.dart';
import 'package:beatask_flutter/core/services/log/log.dart';
import 'package:beatask_flutter/core/services/storage/storage.dart';
import 'package:beatask_flutter/features/auth/data/models/user_model.dart';
import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';

import 'base_interceptor.dart';

final BaseHttp baseHttp = BaseHttp();

class BaseHttp {
  static final BaseHttp _service = BaseHttp._internal();
  Response? lastResponse;

  factory BaseHttp() => _service;

  BaseHttp._internal();

  static const classTag = "BaseHTTP";

  static GetStorage get apiCacheStorage => _storage;
  static final GetStorage _storage = GetStorage('api_cache_container');

  static bool isStorageReady = false;
  static const _tokenStorageKey = "authentication_token";
  static const _tokenNotFoundKey = "TOKEN_DELETED";
  static const _authDataStorageKey = "authentication_data";

  static _initializeStorage() async {
    isStorageReady = false;
    try {
      await GetStorage.init('api_cache_container').then((_) {
        isStorageReady = true;
      });
    } catch (e) {
      kLog("error in api cache initialization..",
          logStatus: LogStatus.ERROR, tag: classTag);
    }
  }

  static String baseURL = Constants.env.apiUrl();

  static int maxRedirects = 3;
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: baseURL,
      maxRedirects: maxRedirects,
      receiveDataWhenStatusError: true,
      validateStatus: (status) => status! <= 500,
    ),
  );

  static initializeAPIServices() async {
    await _initializeStorage();
    await _interceptorsInitialization();
  }

  static appendInterceptor(InterceptorsWrapper interceptor) =>
      _dio.interceptors.add(interceptor);

  static _interceptorsInitialization() {
    _dio.interceptors.add(BaseInterceptor());
  }

  static storeToken(String token) async {
    try {
      await _storage.write(_tokenStorageKey, token);
    } catch (e) {
      kLog("Error storing token!", tag: classTag, logStatus: LogStatus.ERROR);
    }
  }

  static String? getToken() {
    try {
      if (StorageService.hasData(StorageKeys.user)) {
        return UserModel.fromJson((StorageService.getValue(StorageKeys.user)))
            .accessToken;
      }
    } catch (e) {
      print('token error$e');
      kLog("error getting token!", tag: classTag, logStatus: LogStatus.ERROR);
    }
    return null;
  }

  /// Clears the [apiCacheStorage] and clears the Stored Token.
  static clearCacheStorage() async {
    await _storage.write(_tokenStorageKey, _tokenNotFoundKey);
    await _storage.erase();
  }

  ///Store authentication data in [apiCacheStorage].
  static storeAuthData(Map<String, dynamic>? data) {
    try {
      _storage.write(_authDataStorageKey, data);
    } catch (e) {
      kLog("Error storing auth data!",
          tag: classTag, logStatus: LogStatus.ERROR);
    }
  }

  ///Get authentication data in [apiCacheStorage].
  static getAuthData() {
    try {
      return _storage.read(_authDataStorageKey);
    } catch (e) {
      kLog("Error getting auth data!",
          tag: classTag, logStatus: LogStatus.ERROR);
    }
    return null;
  }

  Future<T?> get<T>({
    required String endPointURL,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? header,
    bool addToCache = true,
  }) async {
    try {
      Response response = await _dio.get(
        endPointURL,
        options: Options(headers: header),
        queryParameters: queryParameters,
      );
      lastResponse = response;
      if (response.statusCode == 200) {
        if (addToCache) _storage.write(endPointURL, response.data);
        return response.data;
      } else {
        return null;
      }
    } catch (e) {
      kLog("GET error: $e", tag: classTag, logStatus: LogStatus.ERROR);
      return null;
    }
  }

  Future<T?> post<T>({
    required String endPointURL,
    dynamic data,
    Map<String, dynamic>? header,
    bool addToCache = true,
  }) async {
    try {
      final headers = Map<String, dynamic>.from(header ?? {});

      if (data is FormData) {
        headers['Content-Type'] = 'multipart/form-data';
      } else {
        headers['Content-Type'] = 'application/json';
      }

      final token = getToken();
      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }

      Response response = await _dio.post(
        endPointURL,
        data: data,
        options: Options(
          headers: headers,
          validateStatus: (status) => status! < 500,
        ),
        onSendProgress: (sent, total) {
          if (total != -1) {
            kLog(
              'Upload progress: ${(sent / total * 100).toStringAsFixed(0)}%',
            );
          }
        },
      );

      lastResponse = response;
      return response.data as T;
    } on DioException catch (e) {
      kLog('POST error to $endPointURL: ${e.message}');
      rethrow;
    }
  }
}
