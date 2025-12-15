// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lab05/main.dart';
import 'package:lab05/screens/profile_screen.dart';
import 'package:lab05/models/user_model.dart';

void main() {
  testWidgets('App starts at Login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Verify that login email field is present
    expect(find.byKey(const Key('login_email')), findsOneWidget);
  });

  testWidgets('Login shows loading indicator and navigates', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // Enter valid email and password
    await tester.enterText(
      find.byKey(const Key('login_email')),
      'test@example.com',
    );
    await tester.enterText(find.byKey(const Key('login_password')), 'password');

    await tester.tap(find.byKey(const Key('login_button')));
    await tester.pump();

    // Loading indicator is shown
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Wait for the simulated network
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    // Should navigate to Home screen
    expect(find.text('ยินดีต้อนรับ!'), findsOneWidget);
  });

  testWidgets('Register phone field validates in real-time', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // Navigate to Register
    await tester.tap(find.text('ลงทะเบียน'));
    await tester.pumpAndSettle();

    // Enter an invalid phone number
    await tester.enterText(find.byKey(const Key('register_phone')), '123');
    await tester.pump();

    // Should show validation message
    expect(find.text('กรุณากรอกเบอร์ที่ถูกต้อง'), findsOneWidget);
  });

  testWidgets('Login real-time validation for email and password', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    // Enter invalid email
    await tester.enterText(find.byKey(const Key('login_email')), 'abc');
    await tester.pump();
    expect(find.text('รูปแบบอีเมลไม่ถูกต้อง'), findsOneWidget);

    // Enter short password
    await tester.enterText(find.byKey(const Key('login_password')), '123');
    await tester.pump();
    expect(find.text('รหัสผ่านต้องมีอย่างน้อย 6 ตัวอักษร'), findsOneWidget);
  });

  testWidgets('Profile editing saves and shows snackbar', (
    WidgetTester tester,
  ) async {
    final user = User(name: 'T', email: 't@example.com', phone: '');
    await tester.pumpWidget(MaterialApp(home: ProfileScreen(user: user)));

    // Enter new phone
    await tester.enterText(
      find.byKey(const Key('profile_phone')),
      '0812345678',
    );
    await tester.tap(find.byKey(const Key('profile_save')));
    await tester.pumpAndSettle();

    // SnackBar shown
    expect(find.text('บันทึกเรียบร้อย'), findsOneWidget);
  });
}
