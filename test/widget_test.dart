// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

// Widget tests for the app's onboarding, account, and recovery navigation.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pill_track/main.dart';
import 'package:pill_track/navigation/app_routes.dart';

void main() {
  testWidgets('welcome flows through onboarding to account creation', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PillTrackApp());

    expect(find.text('PILL TRACK'), findsOneWidget);
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Never miss a daily dose'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Create Account'));
    await tester.pumpAndSettle();

    expect(find.text('Set up your personal medicine profile'), findsOneWidget);
  });

  testWidgets('sign-in and account creation links switch screens', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PillTrackApp());

    await tester.tap(find.text('Continue as Eleanor Vance (Demo)'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);

    await tester.ensureVisible(find.text('Create Account'));
    await tester.tap(find.text('Create Account'));
    await tester.pumpAndSettle();
    expect(find.text('Set up your personal medicine profile'), findsOneWidget);

    await tester.ensureVisible(find.text('Sign In'));
    await tester.tap(find.text('Sign In').last);
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);
  });

  testWidgets('sign-in password visibility can be toggled', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PillTrackApp());
    await tester.tap(find.text('Continue as Eleanor Vance (Demo)'));
    await tester.pumpAndSettle();

    final passwordField = find.byType(EditableText).at(1);
    expect(tester.widget<EditableText>(passwordField).obscureText, isTrue);

    await tester.tap(find.byTooltip('Show password'));
    await tester.pump();
    expect(tester.widget<EditableText>(passwordField).obscureText, isFalse);

    await tester.tap(find.byTooltip('Hide password'));
    await tester.pump();
    expect(tester.widget<EditableText>(passwordField).obscureText, isTrue);
  });

  testWidgets(
    'create account password fields toggle visibility independently',
    (WidgetTester tester) async {
      await tester.pumpWidget(const PillTrackApp());
      await tester.tap(find.text('Continue as Eleanor Vance (Demo)'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Create Account'));
      await tester.tap(find.text('Create Account'));
      await tester.pumpAndSettle();

      final editableFields = find.byType(EditableText);
      expect(
        tester.widget<EditableText>(editableFields.at(2)).obscureText,
        isTrue,
      );
      expect(
        tester.widget<EditableText>(editableFields.at(3)).obscureText,
        isTrue,
      );

      await tester.tap(find.byTooltip('Show password'));
      await tester.pump();
      expect(
        tester.widget<EditableText>(editableFields.at(2)).obscureText,
        isFalse,
      );
      expect(
        tester.widget<EditableText>(editableFields.at(3)).obscureText,
        isTrue,
      );

      await tester.ensureVisible(find.byTooltip('Show confirm password'));
      await tester.tap(find.byTooltip('Show confirm password'));
      await tester.pump();
      expect(
        tester.widget<EditableText>(editableFields.at(2)).obscureText,
        isFalse,
      );
      expect(
        tester.widget<EditableText>(editableFields.at(3)).obscureText,
        isFalse,
      );
    },
  );

  testWidgets('forgot password validates email and confirms the demo request', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PillTrackApp());
    await tester.tap(find.text('Continue as Eleanor Vance (Demo)'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Forgot password?'));
    await tester.tap(find.text('Forgot password?'));
    await tester.pumpAndSettle();
    expect(find.text('Secure account recovery'), findsOneWidget);

    await tester.ensureVisible(find.text('Send Reset Instructions'));
    await tester.tap(find.text('Send Reset Instructions'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a valid email address'), findsOneWidget);

    await tester.enterText(
      find.byType(TextFormField),
      'eleanor.vance@example.com',
    );
    await tester.tap(find.text('Send Reset Instructions'));
    await tester.pumpAndSettle();
    expect(find.text('Reset request recorded'), findsOneWidget);
    expect(find.textContaining('does not send email yet'), findsOneWidget);

    await tester.tap(find.text('Back to Sign In'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);
  });

  testWidgets('validated sign-in reaches the home screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PillTrackApp());
    await tester.tap(find.text('Continue as Eleanor Vance (Demo)'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Sign In'));
    await tester.tap(find.text('Sign In').last);
    await tester.pumpAndSettle();
    expect(find.text('NEXT REMINDER'), findsOneWidget);
  });

  testWidgets('validated account creation reaches the home screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PillTrackApp());
    await tester.tap(find.text('Continue as Eleanor Vance (Demo)'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Create Account'));
    await tester.tap(find.text('Create Account'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'Eleanor Vance');
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'eleanor.vance@example.com',
    );
    await tester.enterText(find.byType(TextFormField).at(2), 'password123');
    await tester.enterText(find.byType(TextFormField).at(3), 'password123');
    await tester.ensureVisible(find.text('Create My Account'));
    await tester.tap(find.text('Create My Account'));
    await tester.pumpAndSettle();
    expect(find.text('NEXT REMINDER'), findsOneWidget);
  });

  testWidgets('all prototype pages are registered and can be opened', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PillTrackApp());
    final welcomeContext = tester.element(find.text('PILL TRACK'));
    const routes = [
      AppRoutes.home,
      AppRoutes.medicines,
      AppRoutes.reminders,
      AppRoutes.medicineDetails,
      AppRoutes.addMedicine,
      AppRoutes.scanner,
      AppRoutes.scanResults,
      AppRoutes.historyReports,
      AppRoutes.expiryTracking,
      AppRoutes.stockManagement,
      AppRoutes.purchaseHistory,
      AppRoutes.settings,
      AppRoutes.profile,
      AppRoutes.notifications,
    ];

    for (final route in routes) {
      Navigator.of(welcomeContext).pushNamed(route);
      await tester.pumpAndSettle();
      Navigator.of(welcomeContext).pop();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('bottom navigation switches and highlights each main tab', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PillTrackApp());
    await tester.tap(find.text('Continue as Eleanor Vance (Demo)'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Sign In'));
    await tester.tap(find.text('Sign In').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Medicines').last);
    await tester.pumpAndSettle();
    expect(find.text('My Medicines'), findsOneWidget);

    await tester.tap(find.text('Alerts').last);
    await tester.pumpAndSettle();
    expect(find.text('Notifications'), findsOneWidget);

    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();
    expect(find.text('Profile'), findsNWidgets(2));

    await tester.tap(find.text('Home').last);
    await tester.pumpAndSettle();
    expect(find.text('NEXT REMINDER'), findsOneWidget);
  });
}
