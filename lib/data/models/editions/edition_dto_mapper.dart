import 'package:le_mans_rollers_live_app/data/models/editions/edition_dto.dart';
import 'package:le_mans_rollers_live_app/domain/models/editions/edition.dart';

extension EditionDtoMapper on EditionDto {
  Edition toDomain() {
    return Edition(year: year, name: name, isLive: isLive);
  }
}
