import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The building under the pointer. The homes in the list and the prices on the map share it.
class HighlightedBuildingNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void show(String buildingId) => state = buildingId;

  /// Only the one that is lit goes out, because the next may light up before the last says so.
  void hide(String buildingId) {
    if (state == buildingId) state = null;
  }
}

final highlightedBuildingProvider = NotifierProvider<HighlightedBuildingNotifier, String?>(
  HighlightedBuildingNotifier.new,
);
