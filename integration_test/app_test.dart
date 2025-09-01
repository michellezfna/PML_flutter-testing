import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter_testing/main.dart' as app; // ganti sesuai nama project kamu

void main() {
  // Inisialisasi integration test
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('End-to-End Login Test', (WidgetTester tester) async {
    // Jalankan aplikasi
    app.main();
    await tester.pumpAndSettle();

    // Cari field berdasarkan ValueKey
    final emailField = find.byKey(const ValueKey('emailField'));
    final passwordField = find.byKey(const ValueKey('passwordField'));
    final loginButton = find.byKey(const ValueKey('loginButton'));
    final dashboardText = find.byKey(const ValueKey('dashboardText'));

    // Isi email & password
    await tester.enterText(emailField, 'user@example.com');
    await tester.enterText(passwordField, '12345');

    // Tekan tombol login
    await tester.tap(loginButton);
    await tester.pumpAndSettle();

    // Pastikan sudah pindah ke Dashboard
    expect(dashboardText, findsOneWidget);
  });
}
