import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rows_columns/main.dart';

void main() {
  testWidgets('Rows & Columns displays correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const RowsColumnsApp());

    expect(find.text('Rows & Columns'), findsOneWidget);
    expect(find.text('Red'), findsOneWidget);
    expect(find.text('Green'), findsOneWidget);
    expect(find.text('Blue'), findsOneWidget);
    expect(find.text('Orange'), findsOneWidget);
    expect(find.text('Created by Habibun-najal K. Kayting'), findsOneWidget);
  });
}