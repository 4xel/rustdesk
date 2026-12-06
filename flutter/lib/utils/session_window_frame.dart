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
