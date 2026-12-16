import 'package:le_mans_rollers_live_app/data/repositories/editions/edition_repository.dart';
import 'package:le_mans_rollers_live_app/domain/models/editions/edition.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [EditionUseCase].
final editionUseCaseProvider = Provider<EditionUseCase>((ref) {
  return EditionUseCase(editionRepository: ref.read(editionRepositoryProvider));
});

/// Use case for the editions of the event: the live one and the past ones kept in the history.
class EditionUseCase {
  const EditionUseCase({required this.editionRepository});

  final EditionRepository editionRepository;

  /// Gets the editions whose results can be displayed, the most recent first.
  Future<List<Edition>> getEditions() {
    return editionRepository.getEditions();
  }
}
