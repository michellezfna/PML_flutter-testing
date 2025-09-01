import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_testing/pages/login_page.dart';

void main() {
  testWidgets("Login test dengan ValueKey", (WidgetTester tester) async {
    // Render LoginPage
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    // Cari textfield email dan password
    final emailField = find.byKey(const ValueKey("emailField"));
    final passwordField = find.byKey(const ValueKey("passwordField"));
    final loginButton = find.byKey(const ValueKey("loginButton"));

    // Input email dan password
    await tester.enterText(emailField, "test@mail.com");
    await tester.enterText(passwordField, "1234");

    // Klik login
    await tester.tap(loginButton);
    await tester.pump();

    // Verifikasi hasil
    expect(find.text("Login berhasil"), findsOneWidget);
  });
}
