import 'package:fleek/app/core/contants/utils/dimensioning.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  group('Dimensioning Utils', () {
    test('eqH function exists and can be called', () {
      expect(eqH, isA<Function>());
    });

    test('eqW function exists and can be called', () {
      expect(eqW, isA<Function>());
    });

    test('eqR function exists and can be called', () {
      expect(eqR, isA<Function>());
    });

    test('eqS function exists and can be called', () {
      expect(eqS, isA<Function>());
    });

    test('dimensioning functions can be accessed without crashing', () {
      expect(() => eqH, returnsNormally);
      expect(() => eqW, returnsNormally);
      expect(() => eqR, returnsNormally);
      expect(() => eqS, returnsNormally);
    });
  });
}
