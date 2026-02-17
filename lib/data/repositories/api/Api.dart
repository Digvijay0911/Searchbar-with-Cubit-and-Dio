import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class Api {
  Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://jsonplaceholder.typicode.com',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      responseType: ResponseType.json,
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json; charset=utf-8',
        // Add a user-agent to avoid some network blocks
        'User-Agent': 'flutter-app/1.0',
      },
      // keep responses for 4xx so caller can inspect status/body
      validateStatus: (status) => (status ?? 0) < 500,
    ),
  );

  Api() {
    dio.interceptors.add(PrettyDioLogger());
  }

  Dio get sendRequest => dio;
}
