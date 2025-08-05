import 'package:fleek/features/time_sheets/view/time_sheet_page.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/helpers.dart';

void main() {
  group('App', () {
    testWidgets('renders TimeSheetPage', (tester) async {
      await tester.pumpAppWithRouter();
      expect(find.byType(TimeSheetPage), findsOneWidget);
    });
  });
}
