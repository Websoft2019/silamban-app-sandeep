import 'package:dio/dio.dart';

abstract class ScoreRemoteDataSource {
  Future<Response<dynamic>> fetchScore({
    required String playerId,
    required String groupId,
  });

  Future<Response<dynamic>> updateScore({
    required String playerId,
    required String groupId,
    required bool add,
  });

  Future<Response<dynamic>> sendCard({
    required String playerId,
    required String groupId,
    required String cardType,
  });

  Future<Response<dynamic>> finish({
    required String playerId,
    required String groupId,
  });
}

class ScoreRemoteDataSourceImpl implements ScoreRemoteDataSource {
  final Dio _dio;
  ScoreRemoteDataSourceImpl(this._dio);

  @override
  Future<Response<dynamic>> fetchScore({
    required String playerId,
    required String groupId,
  }) {
    return _dio.get('/score/$playerId/$groupId');
  }

  @override
  Future<Response<dynamic>> updateScore({
    required String playerId,
    required String groupId,
    required bool add,
  }) {
    return _dio.post('/score', data: {
      "group_id": groupId,
      "player_id": playerId,
      "add": add,
    });
  }

  @override
  Future<Response<dynamic>> sendCard({
    required String playerId,
    required String groupId,
    required String cardType,
  }) {
    final Map<String, dynamic> body = {
      "player_id": playerId,
      "group_id": groupId,
    };
    if (cardType == "Yellow 1") {
      body["yellow1"] = true;
    } else if (cardType == "Yellow 2") {
      body["yellow2"] = true;
    } else if (cardType == "Red") {
      body["red"] = true;
    }
    return _dio.post('/card', data: body);
  }

  @override
  Future<Response<dynamic>> finish({
    required String playerId,
    required String groupId,
  }) {
    return _dio.post('/finish', data: {
      "player_id": playerId,
      "group_id": groupId,
    });
  }
}
