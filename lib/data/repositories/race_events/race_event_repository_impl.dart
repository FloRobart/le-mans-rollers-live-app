import 'package:le_mans_rollers_live_app/data/models/race_events/race_event_dto_mapper.dart';
import 'package:le_mans_rollers_live_app/data/repositories/race_events/race_event_repository.dart';
import 'package:le_mans_rollers_live_app/data/repositories/race_events/race_event_repository_remote.dart';
import 'package:le_mans_rollers_live_app/domain/models/race_events/race_event.dart';

class RaceEventRepositoryImpl implements RaceEventRepository {
  const RaceEventRepositoryImpl({required this.remote});

  final RaceEventRepositoryRemote remote;

  @override
  Future<RaceEvent> getRaceEvent({int? year}) async {
    final requestedAt = DateTime.now();
    final raceEvent = await remote.getRaceEvent(year: year);
    final receivedAt = DateTime.now();

    /* The server read its clock somewhere between the request and the response: the middle is the best estimate */
    final halfRoundTrip = receivedAt.difference(requestedAt) ~/ 2;

    return raceEvent.toDomain(receivedAround: requestedAt.add(halfRoundTrip));
  }
}
