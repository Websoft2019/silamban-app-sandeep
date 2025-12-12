import 'package:dio/dio.dart';

abstract class CampaignRemoteDataSource {
  Future<Response<dynamic>> fetchCampaigns();
}

class CampaignRemoteDataSourceImpl implements CampaignRemoteDataSource {
  final Dio _dio;
  CampaignRemoteDataSourceImpl(this._dio);

  @override
  Future<Response<dynamic>> fetchCampaigns() {
    return _dio.get('/campaigns');
  }
}
