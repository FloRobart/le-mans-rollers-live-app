import 'package:le_mans_rollers_live_app/data/repositories/editions/edition_repository_impl.dart';
import 'package:le_mans_rollers_live_app/data/repositories/editions/edition_repository_remote.dart';
import 'package:le_mans_rollers_live_app/data/services/api/editions/edition_api_client.dart';
import 'package:le_mans_rollers_live_app/domain/models/editions/edition.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [EditionRepository].
final editionRepositoryProvider = Provider<EditionRepository>((ref) {
  final remote = EditionRepositoryRemote(
    editionApiClient: ref.read(editionApiClientProvider),
  );

  return EditionRepositoryImpl(remote: remote);
});

/// Repository interface for the editions of the event.
abstract class EditionRepository {
  /// Gets the editions whose results can be displayed, the most recent first.
  Future<List<Edition>> getEditions();
}
