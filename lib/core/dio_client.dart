import 'package:dio/dio.dart';
import 'constants.dart';
class DioClient {
  static Dio get instance {
    final dio = Dio(BaseOptions(
      baseUrl: AppContants.baseUrl,
      headers:{'X-DB-NAME':AppContants.xDbName}
      ));
    return dio;
  } 

}
