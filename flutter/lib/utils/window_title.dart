/// [display] is 0-based; the title shows it 1-based, like the toolbar.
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
