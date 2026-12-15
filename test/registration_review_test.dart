import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:work_path_test/pages/register_page.dart';

void main() {
  testWidgets('注册时拦截不一致的密码', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: RegisterPage()));
    final fields = find.byType(TextField);
    expect(fields, findsNWidgets(4));
    await tester.enterText(fields.at(0), 'tester');
    await tester.enterText(fields.at(1), 'example-pass');
    await tester.enterText(fields.at(2), 'different');
    await tester.ensureVisible(find.text('注册'));
    await tester.tap(find.text('注册'));
    await tester.pump();
    expect(find.text('两次输入的密码不一致'), findsOneWidget);
  });
}
