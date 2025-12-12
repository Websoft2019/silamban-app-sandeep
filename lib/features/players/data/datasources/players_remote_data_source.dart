import 'package:dio/dio.dart';

abstract class PlayersRemoteDataSource {
  Future<Response<dynamic>> fetchPlayers(String groupId);
}

class PlayersRemoteDataSourceImpl implements PlayersRemoteDataSource {
  final Dio _dio;
  PlayersRemoteDataSourceImpl(this._dio);

  @override
  Future<Response<dynamic>> fetchPlayers(String groupId) {
    return _dio.get('/players/$groupId');
  }
}
