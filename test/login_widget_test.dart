import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_testing/pages/login_page.dart';
import 'package:flutter_testing/pages/dashboard_page.dart';

void main() {
  testWidgets('Login flow test', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        routes: {
          '/': (context) => const LoginPage(),
          '/dashboard': (context) => const DashboardPage(),
        },
      ),
    );

    // masukin email & password
    await tester.enterText(find.byKey(const ValueKey('emailField')), 'test@example.com');
    await tester.enterText(find.byKey(const ValueKey('passwordField')), '123456');

    // tekan login button
    await tester.tap(find.byKey(const ValueKey('loginButton')));
    await tester.pumpAndSettle();

    // verifikasi berhasil ke dashboard
    expect(find.byKey(const ValueKey('dashboardText')), findsOneWidget);
  });
}
