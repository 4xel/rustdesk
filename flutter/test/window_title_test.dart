import 'package:flutter_hbb/common/window_title.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('formatSessionWindowTitle', () {
    const windowName = 'Remote Desktop - RustDesk';

    test('is label and window name when no display is shown', () {
      expect(
        formatSessionWindowTitle(
          label: 'Office PC',
          windowName: windowName,
          display: null,
        ),
        'Office PC - Remote Desktop - RustDesk',
      );
    });

    test('adds the 1-based display number after the label', () {
      expect(
        formatSessionWindowTitle(
          label: 'Office PC',
          windowName: windowName,
          display: 1,
        ),
        'Office PC - Display 2 - Remote Desktop - RustDesk',
      );
    });

    test('shows no number when all displays are in one window', () {
      expect(
        formatSessionWindowTitle(
          label: 'Office PC',
          windowName: windowName,
          display: -1,
        ),
        'Office PC - Remote Desktop - RustDesk',
      );
    });
  });

  group('windowTitleDisplay', () {
    test('is the current display when enabled and the peer info is in', () {
      expect(
        windowTitleDisplay(
          enabled: true,
          peerInfoReceived: true,
          currentDisplay: 2,
        ),
        2,
      );
    });

    test('is null when the option is off', () {
      expect(
        windowTitleDisplay(
          enabled: false,
          peerInfoReceived: true,
          currentDisplay: 2,
        ),
        isNull,
      );
    });

    test('is null before the peer has reported its display', () {
      // Until then the current display is still the default 0, which would
      // briefly name the wrong display.
      expect(
        windowTitleDisplay(
          enabled: true,
          peerInfoReceived: false,
          currentDisplay: 0,
        ),
        isNull,
      );
    });
  });
}
