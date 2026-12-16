import 'package:le_mans_rollers_live_app/ui/core/editions/edition_controller.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/live_resource.dart';
import 'package:le_mans_rollers_live_app/ui/core/live/live_resource_notifier.dart';

/// Base of the controllers keeping the data of the displayed edition up to date.
///
/// Choosing another edition loads its data from scratch: the data on screen belongs to the previous one.
/// The results of a past edition never change: they are not refreshed once received.
abstract class EditionResourceNotifier<T> extends LiveResourceNotifier<T> {
  /// Year of the displayed edition, null for the live edition.
  int? get editionYear => ref.read(selectedEditionProvider)?.year;

  @override
  bool get keepsChanging => ref.read(selectedEditionProvider) == null;

  @override
  LiveResource<T> build() {
    ref.watch(selectedEditionProvider);

    return super.build();
  }
}
