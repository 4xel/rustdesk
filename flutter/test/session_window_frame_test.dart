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

  group('parseSessionDisplays', () {
    test('reads a comma-separated list', () {
      expect(parseSessionDisplays('2,0,3'), [2, 0, 3]);
    });

    test('ignores empty and invalid values', () {
      expect(parseSessionDisplays(''), isEmpty);
      expect(parseSessionDisplays('1,x,'), [1]);
    });
  });

  group('sessionDisplaysToReopen', () {
    test('skips the display the first window already shows', () {
      expect(
          sessionDisplaysToReopen(
              openDisplays: [3, 0, 1, 2], currentDisplay: 3, displayCount: 4),
          [0, 1, 2]);
    });

    test('skips displays the peer no longer has', () {
      expect(
          sessionDisplaysToReopen(
              openDisplays: [0, 1, 5], currentDisplay: 0, displayCount: 2),
          [1]);
    });

    test('opens nothing when nothing was open', () {
      expect(
          sessionDisplaysToReopen(
              openDisplays: [], currentDisplay: 0, displayCount: 4),
          isEmpty);
    });
  });
}
