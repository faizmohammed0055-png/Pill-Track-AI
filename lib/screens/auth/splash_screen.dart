import 'package:flutter/material.dart';
import 'package:pill_track/navigation/app_routes.dart';

class PillTrackWelcomeScreen extends StatelessWidget {
  const PillTrackWelcomeScreen({super.key});

  static const Color _primaryTeal = Color(0xFF119473);
  static const Color _buttonTeal = Color(0xFF006B58);
  static const Color _bgColor = Color(0xFFF8F9F9);
  static const Color _textDark = Color(0xFF1A1C1C);
  static const Color _textMuted = Color(0xFF4A4E4E);
  static const Color _borderLight = Color(0xFFE1E5E4);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            children: [
              const Spacer(flex: 3),

              // App Icon Card
              Container(
                width: 112,
                height: 112,
                decoration: BoxDecoration(
                  color: _primaryTeal,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: _primaryTeal.withValues(alpha: 0.25),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.medication_rounded,
                  size: 56,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 28),

              // Title
              const Text(
                'PILL TRACK',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                  color: _textDark,
                ),
              ),

              const SizedBox(height: 14),

              // Subtitle
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 320),
                child: Text(
                  'Calm, reliable medicine\nreminders, expiry alerts, and AI\npackaging scans.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    height: 1.45,
                    fontWeight: FontWeight.w400,
                    color: _textMuted,
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // Trust Pill Badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: _borderLight, width: 1.2),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.verified_user_outlined,
                      size: 18,
                      color: _primaryTeal,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Built for daily peace of mind',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: _textDark,
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(flex: 4),

              // Primary CTA Button
              SizedBox(
                width: double.infinity,
                height: 58,
                child: FilledButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.onboarding),
                  style: FilledButton.styleFrom(
                    backgroundColor: _buttonTeal,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.2,
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Get Started'),
                      SizedBox(width: 10),
                      Icon(Icons.arrow_forward_rounded, size: 20),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 18),

              // Secondary Demo Action
              TextButton(
                onPressed: () => Navigator.pushNamed(context, AppRoutes.signIn),
                style: TextButton.styleFrom(
                  foregroundColor: _textMuted,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                ),
                child: const Text(
                  'Continue as Eleanor Vance (Demo)',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                ),
              ),

              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
