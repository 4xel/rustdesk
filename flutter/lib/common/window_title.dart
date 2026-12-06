/// Builds the title of a desktop session window.
///
/// [display] is the 0-based index of the remote display shown in the window,
/// or null when the title should not name a display. A negative index
/// (all displays in one window) names no display either. The number in the
/// title is 1-based, matching the display buttons in the toolbar, so scripts
/// and window managers can tell the windows of one session apart, for example
/// "Office PC - Display 2 - Remote Desktop - RustDesk". Like "Remote Desktop",
/// "Display" is not translated, so the title reads the same in every language.
String formatSessionWindowTitle({
  required String label,
  required String windowName,
  required int? display,
}) {
  if (display == null || display < 0) {
    return '$label - $windowName';
  }
  return '$label - Display ${display + 1} - $windowName';
}

/// The display to name in a remote desktop window title, or null for none.
///
/// [peerInfoReceived] guards against the default current display (0) that a
/// session has before the peer reports which display the window shows.
int? windowTitleDisplay({
  required bool enabled,
  required bool peerInfoReceived,
  required int currentDisplay,
}) {
  if (!enabled || !peerInfoReceived) return null;
  return currentDisplay;
}
