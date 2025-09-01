// file: test/dashboard_page_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// DashboardPage langsung di sini supaya satu file
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard")),
      body: const Center(
        child: Text(
          "Welcome to Dashboard!",
          key: Key('dashboardText'),
        ),
      ),
    );
  }
}

void main() {
  testWidgets('DashboardPage shows welcome text', (WidgetTester tester) async {
    // Render DashboardPage langsung
    await tester.pumpWidget(
      MaterialApp(
        home: const DashboardPage(),
      ),
    );

    // Cek apakah widget dengan key 'dashboardText' muncul
    final dashboardText = find.byKey(const Key('dashboardText'));
    expect(dashboardText, findsOneWidget);
  });
}
