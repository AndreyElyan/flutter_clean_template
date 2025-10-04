import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_clean_template/core/utils/logger.dart';

void main() {
  group('AppLogger', () {
    test('should log debug message without errors', () {
      expect(() => AppLogger.d('Debug message'), returnsNormally);
    });

    test('should log info message without errors', () {
      expect(() => AppLogger.i('Info message'), returnsNormally);
    });

    test('should log warning message without errors', () {
      expect(() => AppLogger.w('Warning message'), returnsNormally);
    });

    test('should log error message without errors', () {
      expect(() => AppLogger.e('Error message'), returnsNormally);
    });
  });
}
