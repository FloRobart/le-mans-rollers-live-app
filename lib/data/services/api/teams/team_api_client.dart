import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:le_mans_roller_live_app/data/models/team_with_pagination/team_with_pagination_dto.dart';
import 'package:le_mans_roller_live_app/data/services/api/api_client.dart';
import 'package:le_mans_roller_live_app/config/app_config.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Fournit une instance asynchrone d'[TeamApiClient].
final teamApiClientProvider = Provider<TeamApiClient>((ref) {
  return TeamApiClient(apiClient: ref.read(apiClientProvider));
});

/// Team-specific API wrapper using the shared [ApiClient] transport.
class TeamApiClient {
  const TeamApiClient({required this.apiClient});

  final ApiClient apiClient;

  static final String _baseUrl = '${AppConfig.dataUrl}/teams/laps';

  /// Get the list of operations for the current user.
  /// The server is expected to return a list of operations if the JWT is valid.
  Future<TeamWithPaginationDto> getTeamWithPagination() async {
    final response = await apiClient.request(
      HttpMethod.get,
      _baseUrl,
      authenticated: false,
    );

    final dynamic rawData = response.data;

    if (rawData is Map<String, dynamic>) {
      return TeamWithPaginationDto.fromJson(rawData);
    }

    if (rawData is String) {
      final decoded = jsonDecode(rawData);
      return TeamWithPaginationDto.fromJson(decoded);
    }

    throw FormatException(
      'Unexpected operations payload type: ${rawData.runtimeType}',
    );
  }
}
