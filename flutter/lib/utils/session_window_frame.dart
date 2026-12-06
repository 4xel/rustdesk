/// The peer option key a session window frame is saved under. A [display] of
/// 0 or higher gives the key of that remote display.
String sessionWindowFrameKey(String prefix, String windowTypeName,
    {int? display}) {
  final key = prefix + windowTypeName;
  if (display == null || display < 0) return key;
  return '${key}_display_$display';
}

/// The remote display whose own frame a session window saves, or null for the
/// frame shared by the peer. Only a window opened for one display with
/// "Show displays as individual windows" on saves per display.
int? sessionWindowFrameDisplay({
  required int? openedForDisplay,
  required bool individualWindows,
  required bool useAllMyDisplays,
}) {
  if (openedForDisplay == null || openedForDisplay < 0) return null;
  if (!individualWindows || useAllMyDisplays) return null;
  return openedForDisplay;
}

/// The peer option key of the display windows that were open when the session
/// was last closed from its toolbar.
String sessionOpenDisplaysKey(String prefix, String windowTypeName) =>
    '$prefix${windowTypeName}_displays';

List<int> parseSessionDisplays(String value) =>
    value.split(',').map(int.tryParse).whereType<int>().toList();

/// The displays to open in their own windows when a connection starts: the
/// [openDisplays] the peer still has, except [currentDisplay], which the
/// first window already shows.
List<int> sessionDisplaysToReopen({
  required List<int> openDisplays,
  required int currentDisplay,
  required int displayCount,
}) =>
    openDisplays
        .where((d) => d >= 0 && d < displayCount && d != currentDisplay)
        .toSet()
        .toList()
      ..sort();
