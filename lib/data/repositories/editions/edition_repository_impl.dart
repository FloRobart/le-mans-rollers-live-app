import 'package:le_mans_rollers_live_app/data/models/editions/edition_dto_mapper.dart';
import 'package:le_mans_rollers_live_app/data/repositories/editions/edition_repository.dart';
import 'package:le_mans_rollers_live_app/data/repositories/editions/edition_repository_remote.dart';
import 'package:le_mans_rollers_live_app/domain/models/editions/edition.dart';

class EditionRepositoryImpl implements EditionRepository {
  const EditionRepositoryImpl({required this.remote});

  final EditionRepositoryRemote remote;

  @override
  Future<List<Edition>> getEditions() async {
    final editions = await remote.getEditions();

    return editions.data.map((edition) => edition.toDomain()).toList();
  }
}
