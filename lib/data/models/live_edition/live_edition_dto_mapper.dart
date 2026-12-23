import 'package:intl/intl.dart';
import 'package:le_mans_rollers_live_app/data/models/live_edition/live_edition_dto.dart';
import 'package:le_mans_rollers_live_app/domain/models/live_edition/live_edition.dart';

extension LiveEditionDtoMapper on LiveEditionDto {
  LiveEdition toDomain() {
    return LiveEdition(
      settings: LiveEditionSettings(
        eventId: eventId,
        eventName: eventName,
        raceDate: DateTime.parse(raceDate),
        rankingUrl: rankingUrl,
        lapsUrl: lapsUrl,
      ),
      timingState: timingState,
      teamsCount: teamsCount,
    );
  }
}

extension LiveEditionSettingsMapper on LiveEditionSettings {
  LiveEditionSettingsDto toDto() {
    return LiveEditionSettingsDto(
      eventId: eventId,
      eventName: eventName,
      raceDate: DateFormat('yyyy-MM-dd', 'en').format(raceDate),
      rankingUrl: rankingUrl,
      lapsUrl: lapsUrl,
    );
  }
}

extension RaceresultListsDtoMapper on RaceresultListsDto {
  RaceresultLists toDomain() {
    final raceDate = this.raceDate;

    return RaceresultLists(
      eventName: eventName,
      raceDate: raceDate == null ? null : DateTime.parse(raceDate),
      rankingUrl: rankingUrl,
      lapsUrl: lapsUrl,
    );
  }
}
