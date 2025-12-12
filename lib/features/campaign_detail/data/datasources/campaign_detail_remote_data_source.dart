import 'package:dio/dio.dart';

abstract class CampaignDetailRemoteDataSource {
  Future<Response<dynamic>> fetchDetail(String id);
}

class CampaignDetailRemoteDataSourceImpl
    implements CampaignDetailRemoteDataSource {
  final Dio _dio;
  CampaignDetailRemoteDataSourceImpl(this._dio);

  @override
  Future<Response<dynamic>> fetchDetail(String id) {
    return _dio.get('/campaign/$id');
  }
}
