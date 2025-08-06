import 'package:fleek/app/core/contants/utils/app_padding.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('App Padding Utils', () {
    group('pad function', () {
      test('creates EdgeInsets with both horizontal and vertical padding', () {
        final padding = pad(both: 16);
        expect(
          padding,
          const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        );
      });

      test(
        'creates EdgeInsets with custom horizontal and vertical padding',
        () {
          final padding = pad(horiz: 20, vert: 10);
          expect(
            padding,
            const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          );
        },
      );

      test('creates EdgeInsets with only horizontal padding', () {
        final padding = pad(horiz: 12);
        expect(
          padding,
          const EdgeInsets.symmetric(horizontal: 12),
        );
      });

      test('creates EdgeInsets with only vertical padding', () {
        final padding = pad(vert: 8);
        expect(
          padding,
          const EdgeInsets.symmetric(vertical: 8),
        );
      });

      test('creates EdgeInsets with default values', () {
        final padding = pad();
        expect(
          padding,
          EdgeInsets.zero,
        );
      });

      test('creates EdgeInsets with custom both and overridden values', () {
        final padding = pad(both: 16, horiz: 20, vert: 10);
        expect(
          padding,
          const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        );
      });
    });

    group('padOnly function', () {
      test('creates EdgeInsets.only with all sides specified', () {
        final padding = padOnly(
          top: 10,
          left: 20,
          right: 30,
          bottom: 40,
        );
        expect(
          padding,
          const EdgeInsets.only(
            top: 10,
            left: 20,
            right: 30,
            bottom: 40,
          ),
        );
      });

      test('creates EdgeInsets.only with only top specified', () {
        final padding = padOnly(top: 15);
        expect(
          padding,
          const EdgeInsets.only(top: 15),
        );
      });

      test('creates EdgeInsets.only with only left specified', () {
        final padding = padOnly(left: 25);
        expect(
          padding,
          const EdgeInsets.only(left: 25),
        );
      });

      test('creates EdgeInsets.only with only right specified', () {
        final padding = padOnly(right: 35);
        expect(
          padding,
          const EdgeInsets.only(right: 35),
        );
      });

      test('creates EdgeInsets.only with only bottom specified', () {
        final padding = padOnly(bottom: 45);
        expect(
          padding,
          const EdgeInsets.only(bottom: 45),
        );
      });

      test('creates EdgeInsets.only with no sides specified', () {
        final padding = padOnly();
        expect(
          padding,
          EdgeInsets.zero,
        );
      });

      test('creates EdgeInsets.only with mixed sides specified', () {
        final padding = padOnly(top: 5, right: 15, bottom: 25);
        expect(
          padding,
          const EdgeInsets.only(top: 5, right: 15, bottom: 25),
        );
      });
    });
  });
}
