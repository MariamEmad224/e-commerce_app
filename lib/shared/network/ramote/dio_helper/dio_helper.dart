import 'package:dio/dio.dart';

abstract class DioHelper{
  static Dio? _dio;

  static Future<void> initializeDio()async{
    _dio = Dio(
      BaseOptions(
        baseUrl: "https://student.valuxapps.com/api/",
        receiveDataWhenStatusError: true,
        connectTimeout: const Duration(seconds: 20),
        validateStatus: (status) {
          return (status! < 506);
        },
      ),
    );
  }

  //GET
  static Future<Response> getRequest({
  required String endPoint,
  Map<String,dynamic>? queryParameters,
  Map<String,dynamic>? headers,
  String? token,

})async{
    _dio!.options.headers=headers;
    _dio!.options.headers["Authorization"]=token;
    return await _dio!.get(endPoint,queryParameters: queryParameters);
  }

  //POST
  static Future<Response> postRequest({
  required String endPoint,
  required Map<String,dynamic> data,
    Map<String,dynamic>? headers,
    String? token,

})async{
    _dio!.options.headers=headers;
    _dio!.options.headers["Authorization"]=token;
    return await _dio!.post(endPoint,data: data);
}
// put
  static Future<Response> putRequest({
    required String endPoint,
    required Map<String,dynamic> data,
    Map<String,dynamic>? headers,
    String? token,
  })async{
    _dio!.options.headers=headers;
    _dio!.options.headers["Authorization"]=token;
    return await _dio!.put(endPoint,data: data);
  }
}
