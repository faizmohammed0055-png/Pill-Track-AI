import 'package:flutter/material.dart';
import 'package:pill_track/navigation/app_routes.dart';
import 'package:pill_track/screens/auth/forgot_password_page.dart';
import 'package:pill_track/screens/auth/login_page.dart';
import 'package:pill_track/screens/auth/onbording_page.dart';
import 'package:pill_track/screens/auth/register_page.dart';
import 'package:pill_track/screens/auth/splash_screen.dart';
import 'package:pill_track/screens/pages/add_medicine.dart';
import 'package:pill_track/screens/pages/ai_scanner.dart';
import 'package:pill_track/screens/pages/expiry_tracking.dart';
import 'package:pill_track/screens/pages/history_reports.dart';
import 'package:pill_track/screens/pages/home_page.dart';
import 'package:pill_track/screens/pages/medicine_details.dart';
import 'package:pill_track/screens/pages/medicine_reminders.dart';
import 'package:pill_track/screens/pages/my_medicine.dart';
import 'package:pill_track/screens/pages/notifications.dart';
import 'package:pill_track/screens/pages/profile.dart';
import 'package:pill_track/screens/pages/purchase_history.dart';
import 'package:pill_track/screens/pages/scan_results.dart';
import 'package:pill_track/screens/pages/settings.dart';
import 'package:pill_track/screens/pages/stock_management.dart';

void main() {
  runApp(const PillTrackApp());
}

class PillTrackApp extends StatelessWidget {
  const PillTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pill Track',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0E9372),
          surface: const Color(0xFFF9FAFA),
        ),
      ),
      initialRoute: AppRoutes.welcome,
      routes: {
        AppRoutes.welcome: (_) => const PillTrackWelcomeScreen(),
        AppRoutes.onboarding: (_) => const PillTrackProductOnboardingScreen(),
        AppRoutes.signIn: (_) => const PillTrackSignInScreen(),
        AppRoutes.createAccount: (_) => const PillTrackCreateAccountScreen(),
        AppRoutes.forgotPassword: (_) => const ForgotPasswordScreen(),
        AppRoutes.home: (_) => const PillTrackHomeScreen(),
        AppRoutes.medicines: (_) => const MyMedicinesScreen(),
        AppRoutes.reminders: (_) => const MedicineRemindersScreen(),
        AppRoutes.medicineDetails: (context) {
          final argument = ModalRoute.of(context)?.settings.arguments;
          final medicine = argument is MedicineDetailsData
              ? argument
              : MedicineDetailsData.samples.first;
          return MedicineDetailsScreen(medicine: medicine);
        },
        AppRoutes.addMedicine: (_) => const AddMedicineScreen(),
        AppRoutes.scanner: (_) => const AiMedicineScannerScreen(),
        AppRoutes.scanResults: (_) =>
            const AiScanResultsScreen(result: ScanResultData.sampleMetformin),
        AppRoutes.historyReports: (_) => const HistoryReportsScreen(),
        AppRoutes.expiryTracking: (_) => const ExpiryTrackingScreen(),
        AppRoutes.stockManagement: (_) => const StockManagementScreen(),
        AppRoutes.purchaseHistory: (_) => const PurchaseHistoryScreen(),
        AppRoutes.settings: (_) => const SettingsScreen(),
        AppRoutes.profile: (_) => const ProfileScreen(),
        AppRoutes.notifications: (_) => const NotificationsScreen(),
      },
    );
  }
}
