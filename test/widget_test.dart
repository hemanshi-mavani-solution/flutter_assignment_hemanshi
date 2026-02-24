// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_assignment/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_assignment/src/core/providers/network_providers.dart';
import 'package:flutter_assignment/src/features/product/domain/entities/product.dart';
import 'package:flutter_assignment/src/features/product/presentation/providers/product_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  testWidgets('App bootstraps product screen', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: <Override>[
          productsProvider.overrideWith((Ref ref) async => <Product>[]),
          networkStatusProvider.overrideWith((Ref ref) => Stream<bool>.value(true)),
        ],
        child: MyApp(),
      ),
    );
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
}
