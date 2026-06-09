import 'package:flutter/material.dart';
import 'package:flutter_template/ui/features/home/home_notifier.dart';
import 'package:flutter_template/ui/features/home/home_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../helpers/di_test_helper.dart';
import '../../../helpers/fixtures.dart';

void main() {
  setUp(setupTestDi);
  tearDown(tearDownTestDi);

  testWidgets('renders the loaded user name', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          currentUserProvider.overrideWith((ref) async => user(name: 'Alice')),
        ],
        child: const MaterialApp(home: HomePage()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Hello, Alice'), findsOneWidget);
  });
}
