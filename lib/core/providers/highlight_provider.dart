import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The hovered building, shared by the result list and the map.
class HighlightedBuildingNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void show(String buildingId) => state = buildingId;

  /// Only clears its own highlight. The next item's enter can fire before this one's exit.
  void hide(String buildingId) {
    if (state == buildingId) state = null;
  }
}

final highlightedBuildingProvider = NotifierProvider<HighlightedBuildingNotifier, String?>(
  HighlightedBuildingNotifier.new,
);
