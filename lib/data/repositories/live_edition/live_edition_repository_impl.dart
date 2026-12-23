import 'package:dio/dio.dart';
import 'package:le_mans_rollers_live_app/data/models/live_edition/live_edition_dto_mapper.dart';
import 'package:le_mans_rollers_live_app/data/repositories/live_edition/live_edition_repository.dart';
import 'package:le_mans_rollers_live_app/data/repositories/live_edition/live_edition_repository_remote.dart';
import 'package:le_mans_rollers_live_app/domain/models/live_edition/live_edition.dart';

const _forbiddenStatusCode = 403;

class LiveEditionRepositoryImpl implements LiveEditionRepository {
  const LiveEditionRepositoryImpl({required this.remote});

  final LiveEditionRepositoryRemote remote;

  @override
  Future<LiveEdition?> getLiveEdition() async {
    try {
      final liveEdition = await remote.getLiveEdition();

      return liveEdition.toDomain();
    } on DioException catch (error) {
      if (error.response?.statusCode == _forbiddenStatusCode) {
        return null;
      }

      rethrow;
    }
  }

  @override
  Future<LiveEdition> updateLiveEdition(LiveEditionSettings settings) async {
    final liveEdition = await remote.updateLiveEdition(settings.toDto());

    return liveEdition.toDomain();
  }

  @override
  Future<RaceresultLists> getRaceresultLists(String eventNumber) async {
    final lists = await remote.getRaceresultLists(eventNumber);

    return lists.toDomain();
  }
}
