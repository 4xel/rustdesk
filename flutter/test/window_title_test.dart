import 'package:flutter_hbb/utils/window_title.dart';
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
}
