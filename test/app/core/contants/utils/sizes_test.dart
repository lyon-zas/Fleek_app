import 'package:fleek/app/core/contants/utils/sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Sizes Constants', () {
    group('Sizes class constants', () {
      test('p4 constant is correct', () {
        expect(Sizes.p4, 4.0);
      });

      test('p8 constant is correct', () {
        expect(Sizes.p8, 8.0);
      });

      test('p12 constant is correct', () {
        expect(Sizes.p12, 12.0);
      });

      test('p16 constant is correct', () {
        expect(Sizes.p16, 16.0);
      });

      test('p20 constant is correct', () {
        expect(Sizes.p20, 20.0);
      });

      test('p24 constant is correct', () {
        expect(Sizes.p24, 24.0);
      });

      test('p32 constant is correct', () {
        expect(Sizes.p32, 32.0);
      });

      test('p48 constant is correct', () {
        expect(Sizes.p48, 48.0);
      });

      test('p64 constant is correct', () {
        expect(Sizes.p64, 64.0);
      });

      test('p128 constant is correct', () {
        expect(Sizes.p128, 128.0);
      });

      test('p128 is calculated correctly from p64 + p64', () {
        expect(Sizes.p128, Sizes.p64 + Sizes.p64);
      });
    });

    group('Gap width constants', () {
      test('gapW4 has correct width', () {
        expect(gapW4.width, 4.0);
      });

      test('gapW8 has correct width', () {
        expect(gapW8.width, 8.0);
      });

      test('gapW12 has correct width', () {
        expect(gapW12.width, 12.0);
      });

      test('gapW16 has correct width', () {
        expect(gapW16.width, 16.0);
      });

      test('gapW20 has correct width', () {
        expect(gapW20.width, 20.0);
      });

      test('gapW24 has correct width', () {
        expect(gapW24.width, 24.0);
      });

      test('gapW32 has correct width', () {
        expect(gapW32.width, 32.0);
      });

      test('gapW48 has correct width', () {
        expect(gapW48.width, 48.0);
      });

      test('gapW64 has correct width', () {
        expect(gapW64.width, 64.0);
      });
    });

    group('Gap height constants', () {
      test('gapH4 has correct height', () {
        expect(gapH4.height, 4.0);
      });

      test('gapH8 has correct height', () {
        expect(gapH8.height, 8.0);
      });

      test('gapH12 has correct height', () {
        expect(gapH12.height, 12.0);
      });

      test('gapH16 has correct height', () {
        expect(gapH16.height, 16.0);
      });

      test('gapH20 has correct height', () {
        expect(gapH20.height, 20.0);
      });

      test('gapH24 has correct height', () {
        expect(gapH24.height, 24.0);
      });

      test('gapH32 has correct height', () {
        expect(gapH32.height, 32.0);
      });

      test('gapH48 has correct height', () {
        expect(gapH48.height, 48.0);
      });

      test('gapH64 has correct height', () {
        expect(gapH64.height, 64.0);
      });
    });

    group('SizedBox properties', () {
      test('gapW4 has correct type', () {
        expect(gapW4, isA<SizedBox>());
      });

      test('gapH4 has correct type', () {
        expect(gapH4, isA<SizedBox>());
      });

      test('gapW4 has width but no height', () {
        expect(gapW4.width, 4.0);
        expect(gapW4.height, isNull);
      });

      test('gapH4 has height but no width', () {
        expect(gapH4.height, 4.0);
        expect(gapH4.width, isNull);
      });
    });
  });
}
