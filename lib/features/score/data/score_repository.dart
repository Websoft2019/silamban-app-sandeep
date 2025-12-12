import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:scoring_game/features/score/data/datasources/score_remote_data_source.dart';
import 'package:scoring_game/features/score/domain/repositories/score_repository.dart';

class ScoreRepositoryImpl implements ScoreRepository {
  final ScoreRemoteDataSource _remote;
  ScoreRepositoryImpl(this._remote);

  @override
  Future<(double, String)> fetchScore({
    required String playerId,
    required String groupId,
  }) async {
    try {
      final response =
          await _remote.fetchScore(playerId: playerId, groupId: groupId);
      if (response.statusCode != 200) {
        throw Exception("Failed to fetch score (${response.statusCode}).");
      }
      final data = response.data is String
          ? jsonDecode(response.data as String)
          : response.data;
      final total = double.tryParse(data['data']['totalScore'].toString()) ?? 0;
      final judgeType = (data['data']['judgeType'] ?? "").toString();
      return (total, judgeType);
    } on DioException catch (e) {
      throw Exception(_extractMessage(e, "Failed to fetch score."));
    }
  }

  @override
  Future<double?> updateScore({
    required String playerId,
    required String groupId,
    required bool add,
  }) async {
    try {
      final response = await _remote.updateScore(
        playerId: playerId,
        groupId: groupId,
        add: add,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        try {
          final data = response.data is String
              ? jsonDecode(response.data as String)
              : response.data;
          final newScore = data['data']['totalScore'];
          if (newScore != null) {
            return double.tryParse(newScore.toString());
          }
        } catch (_) {
          return null;
        }
        return null;
      }
      throw Exception("Failed to update score (${response.statusCode}).");
    } on DioException catch (e) {
      throw Exception(
          _extractMessage(e, "Failed to update score. Please try again."));
    }
  }

  @override
  Future<void> sendCard({
    required String playerId,
    required String groupId,
    required String cardType,
  }) async {
    try {
      final response = await _remote.sendCard(
          playerId: playerId, groupId: groupId, cardType: cardType);
      if (response.statusCode != 200) {
        throw Exception("Failed to send card (${response.statusCode}).");
      }
    } on DioException catch (e) {
      throw Exception(
          _extractMessage(e, "Failed to send card. Please try again."));
    }
  }

  @override
  Future<bool> finish({
    required String playerId,
    required String groupId,
  }) async {
    try {
      final response =
          await _remote.finish(playerId: playerId, groupId: groupId);
      if (response.statusCode == 200) {
        final data = response.data is String
            ? jsonDecode(response.data as String)
            : response.data;
        return bool.tryParse(data["status"].toString()) ?? false;
      }
      throw Exception("Failed to finish (${response.statusCode}).");
    } on DioException catch (e) {
      throw Exception(
          _extractMessage(e, "Failed to finish. Please try again."));
    }
  }

  String _extractMessage(DioException e, String fallback) {
    final response = e.response;
    final data = response?.data;
    if (data is Map<String, dynamic>) {
      final message = data['message'] ?? data['error'] ?? data['detail'];
      if (message != null && message.toString().isNotEmpty) {
        return message.toString();
      }
    } else if (data is String && data.isNotEmpty) {
      try {
        final parsed = jsonDecode(data);
        if (parsed is Map<String, dynamic>) {
          final message =
              parsed['message'] ?? parsed['error'] ?? parsed['detail'];
          if (message != null && message.toString().isNotEmpty) {
            return message.toString();
          }
        }
      } catch (_) {
        return data;
      }
    }
    return fallback;
  }
}
