import 'package:flutter_hbb/utils/session_window_frame.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('sessionWindowFrameKey', () {
    test('is the shared key without a display', () {
      expect(sessionWindowFrameKey('wm_', 'RemoteDesktop'), 'wm_RemoteDesktop');
      expect(sessionWindowFrameKey('wm_', 'RemoteDesktop', display: -1),
          'wm_RemoteDesktop');
    });

    test('adds the display', () {
      expect(sessionWindowFrameKey('wm_', 'RemoteDesktop', display: 0),
          'wm_RemoteDesktop_display_0');
      expect(sessionWindowFrameKey('wm_', 'RemoteDesktop', display: 3),
          'wm_RemoteDesktop_display_3');
    });
  });

  group('sessionWindowFrameDisplay', () {
    int? display({
      int? openedForDisplay = 2,
      bool individualWindows = true,
      bool useAllMyDisplays = false,
    }) =>
        sessionWindowFrameDisplay(
          openedForDisplay: openedForDisplay,
          individualWindows: individualWindows,
          useAllMyDisplays: useAllMyDisplays,
        );

    test('is the display the window was opened for', () {
      expect(display(), 2);
      expect(display(openedForDisplay: 0), 0);
    });

    test('is null for the window that started the connection', () {
      expect(display(openedForDisplay: null), isNull);
      expect(display(openedForDisplay: -1), isNull);
    });

    test('is null without individual windows or with all my displays', () {
      expect(display(individualWindows: false), isNull);
      expect(display(useAllMyDisplays: true), isNull);
    });
  });
}
