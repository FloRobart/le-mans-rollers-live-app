import 'package:freezed_annotation/freezed_annotation.dart';

part 'edition.freezed.dart';

/// An edition of the event whose results can be displayed. The event takes place once a year.
@freezed
abstract class Edition with _$Edition {
  const factory Edition({
    required int year,
    required String name,

    /// True for the edition whose results are read live from the timing system.
    /// The results of the other editions never change.
    required bool isLive,
  }) = _Edition;
}
