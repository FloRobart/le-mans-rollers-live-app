import 'package:flutter/foundation.dart';
import 'package:le_mans_rollers_live_app/domain/models/editions/edition.dart';
import 'package:le_mans_rollers_live_app/domain/use_cases/editions/edition_usecase.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/live_resource.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/live_resource_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/*==========*/
/* Editions */
/*==========*/
/// Provides the editions whose results can be displayed, the most recent first.
final editionsControllerProvider =
    NotifierProvider<EditionsController, LiveResource<List<Edition>>>(
      EditionsController.new,
    );

/// A new edition appears once a year: reading the list again from time to time is enough.
const _editionsRefreshInterval = Duration(hours: 1);

class EditionsController extends LiveResourceNotifier<List<Edition>> {
  @override
  Duration get refreshInterval => _editionsRefreshInterval;

  @override
  Future<List<Edition>> load() {
    return ref.read(editionUseCaseProvider).getEditions();
  }

  /// Two lists are never equal with `==`: their editions are compared one by one.
  @override
  bool isSameData(List<Edition>? receivedData, List<Edition> loadedData) =>
      listEquals(receivedData, loadedData);
}

/*===================*/
/* Displayed edition */
/*===================*/
/// Provides the past edition chosen by the user, null while the live edition is displayed.
///
/// The live edition is not stored: when the event moves on to its next edition, the application follows it.
final selectedEditionProvider =
    NotifierProvider<SelectedEditionController, Edition?>(
      SelectedEditionController.new,
    );

class SelectedEditionController extends Notifier<Edition?> {
  @override
  Edition? build() => null;

  /// Displays the results of another edition.
  void selectEdition(Edition edition) {
    state = edition.isLive ? null : edition;
  }

  /// Displays the results of the live edition again.
  void selectLiveEdition() {
    state = null;
  }
}
