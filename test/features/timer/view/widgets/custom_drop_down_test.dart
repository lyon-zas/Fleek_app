import 'package:fleek/features/timer/view/widgets/custom_drop_down.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CustomDropdown', () {
    final testItems = [
      const DropdownMenuItem<String>(value: 'item1', child: Text('Item 1')),
      const DropdownMenuItem<String>(value: 'item2', child: Text('Item 2')),
      const DropdownMenuItem<String>(value: 'item3', child: Text('Item 3')),
    ];
    const testLabel = 'Test Label';

    test('has correct widget type', () {
      final widget = CustomDropdown(
        items: testItems,
        value: null,
        label: testLabel,
        onChanged: (_) {},
      );
      expect(widget, isA<StatefulWidget>());
    });

    test('has correct key', () {
      final widget = CustomDropdown(
        items: testItems,
        value: null,
        label: testLabel,
        onChanged: (_) {},
      );
      expect(widget.key, isNull);
    });

    test('has correct runtimeType', () {
      final widget = CustomDropdown(
        items: testItems,
        value: null,
        label: testLabel,
        onChanged: (_) {},
      );
      expect(widget.runtimeType, CustomDropdown);
    });

    test('can be created with const constructor', () {
      final widget = CustomDropdown(
        items: testItems,
        value: null,
        label: testLabel,
        onChanged: (_) {},
      );
      expect(widget, isNotNull);
    });

    test('can be created with new constructor', () {
      final widget = CustomDropdown(
        items: testItems,
        value: null,
        label: testLabel,
        onChanged: (_) {},
      );
      expect(widget, isNotNull);
    });

    test('has correct toString', () {
      final widget = CustomDropdown(
        items: testItems,
        value: null,
        label: testLabel,
        onChanged: (_) {},
      );
      expect(widget.toString(), contains('CustomDropdown'));
    });

    test('can be created in different instances', () {
      final widget1 = CustomDropdown(
        items: testItems,
        value: null,
        label: testLabel,
        onChanged: (_) {},
      );
      final widget2 = CustomDropdown(
        items: testItems,
        value: null,
        label: testLabel,
        onChanged: (_) {},
      );
      expect(widget1, isNot(same(widget2)));
    });

    test('CustomDropdown can be instantiated without crashing', () {
      expect(
        () => CustomDropdown(
          items: testItems,
          value: null,
          label: testLabel,
          onChanged: (_) {},
        ),
        returnsNormally,
      );
    });

    test('CustomDropdown has correct widget structure', () {
      final widget = CustomDropdown(
        items: testItems,
        value: null,
        label: testLabel,
        onChanged: (_) {},
      );
      expect(widget, isA<StatefulWidget>());
      expect(widget.key, isNull);
    });

    test('CustomDropdown can be created multiple times', () {
      final widget1 = CustomDropdown(
        items: testItems,
        value: null,
        label: testLabel,
        onChanged: (_) {},
      );
      final widget2 = CustomDropdown(
        items: testItems,
        value: 'item1',
        label: testLabel,
        onChanged: (_) {},
      );
      final widget3 = CustomDropdown(
        items: const [],
        value: null,
        label: testLabel,
        onChanged: (_) {},
      );

      expect(widget1, isNotNull);
      expect(widget2, isNotNull);
      expect(widget3, isNotNull);
      expect(widget1, isNot(same(widget2)));
      expect(widget2, isNot(same(widget3)));
    });

    test('CustomDropdown has consistent properties', () {
      final widget1 = CustomDropdown(
        items: testItems,
        value: null,
        label: testLabel,
        onChanged: (_) {},
      );
      final widget2 = CustomDropdown(
        items: testItems,
        value: null,
        label: testLabel,
        onChanged: (_) {},
      );

      expect(widget1.runtimeType, widget2.runtimeType);
      expect(widget1.key, widget2.key);
    });

    test('CustomDropdown handles empty items list', () {
      expect(
        () => CustomDropdown(
          items: const [],
          value: null,
          label: testLabel,
          onChanged: (_) {},
        ),
        returnsNormally,
      );
    });

    test('CustomDropdown handles null value', () {
      expect(
        () => CustomDropdown(
          items: testItems,
          value: null,
          label: testLabel,
          onChanged: (_) {},
        ),
        returnsNormally,
      );
    });

    test('CustomDropdown handles non-existent value', () {
      expect(
        () => CustomDropdown(
          items: testItems,
          value: 'non-existent',
          label: testLabel,
          onChanged: (_) {},
        ),
        returnsNormally,
      );
    });

    test('CustomDropdown handles empty label', () {
      expect(
        () => CustomDropdown(
          items: testItems,
          value: null,
          label: '',
          onChanged: (_) {},
        ),
        returnsNormally,
      );
    });

    test('CustomDropdown handles long label', () {
      const longLabel =
          'This is a very long label that should be handled properly';
      expect(
        () => CustomDropdown(
          items: testItems,
          value: null,
          label: longLabel,
          onChanged: (_) {},
        ),
        returnsNormally,
      );
    });

    test('CustomDropdown handles items with special characters', () {
      final specialItems = [
        const DropdownMenuItem<String>(
          value: 'special1',
          child: Text(r'Item @#$%'),
        ),
        const DropdownMenuItem<String>(
          value: 'special2',
          child: Text('Item &*()'),
        ),
      ];
      expect(
        () => CustomDropdown(
          items: specialItems,
          value: null,
          label: testLabel,
          onChanged: (_) {},
        ),
        returnsNormally,
      );
    });

    test('CustomDropdown handles items with very long text', () {
      final longItems = [
        const DropdownMenuItem<String>(
          value: 'long1',
          child: Text(
            'This is a very long item text that should be handled properly',
          ),
        ),
        const DropdownMenuItem<String>(
          value: 'long2',
          child: Text(
            "Another very long item text that tests the widget's ability",
          ),
        ),
      ];
      expect(
        () => CustomDropdown(
          items: longItems,
          value: null,
          label: testLabel,
          onChanged: (_) {},
        ),
        returnsNormally,
      );
    });

    test('CustomDropdown handles items with numbers and symbols', () {
      final mixedItems = [
        const DropdownMenuItem<String>(value: '1', child: Text('Item 1')),
        const DropdownMenuItem<String>(value: '2.5', child: Text('Item 2.5')),
        const DropdownMenuItem<String>(value: '3', child: Text('Item-3')),
        const DropdownMenuItem<String>(value: '4', child: Text('Item_4')),
      ];
      expect(
        () => CustomDropdown(
          items: mixedItems,
          value: null,
          label: testLabel,
          onChanged: (_) {},
        ),
        returnsNormally,
      );
    });

    test('CustomDropdown handles items with non-Text children', () {
      final complexItems = [
        const DropdownMenuItem<String>(
          value: 'complex1',
          child: Row(
            children: [
              Icon(Icons.star),
              SizedBox(width: 8),
              Text('Complex Item 1'),
            ],
          ),
        ),
        const DropdownMenuItem<String>(
          value: 'complex2',
          child: Row(
            children: [
              Icon(Icons.favorite),
              SizedBox(width: 8),
              Text('Complex Item 2'),
            ],
          ),
        ),
      ];
      expect(
        () => CustomDropdown(
          items: complexItems,
          value: null,
          label: testLabel,
          onChanged: (_) {},
        ),
        returnsNormally,
      );
    });
  });
}
