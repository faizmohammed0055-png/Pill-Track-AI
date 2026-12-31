import 'package:flutter/material.dart';
import 'package:pill_track/navigation/app_routes.dart';

class OnboardingStep {
  final String stepLabel;
  final String title;
  final String subtitle;
  final IconData fallbackIcon;

  const OnboardingStep({
    required this.stepLabel,
    required this.title,
    required this.subtitle,
    required this.fallbackIcon,
  });
}

class PillTrackProductOnboardingScreen extends StatefulWidget {
  const PillTrackProductOnboardingScreen({super.key});

  @override
  State<PillTrackProductOnboardingScreen> createState() =>
      _PillTrackOnboardingScreenState();
}

class _PillTrackOnboardingScreenState
    extends State<PillTrackProductOnboardingScreen> {
  static const Color _brandGreen = Color(0xFF0A6857);
  static const Color _backFill = Color(0xFFECEFED);
  static const Color _backBorder = Color(0xFFD2D8D5);
  static const Color _textPrimary = Color(0xFF141817);
  static const Color _textSecondary = Color(0xFF4A524F);
  static const Color _dotInactive = Color(0xFFBDC4C1);

  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<OnboardingStep> _steps = const [
    OnboardingStep(
      stepLabel: 'Step 1 of 3',
      title: 'Never miss a daily dose',
      subtitle:
          'Clear, large-text reminders with food instructions and simple Mark as Taken or Snooze controls.',
      fallbackIcon: Icons.notifications_active_outlined,
    ),
    OnboardingStep(
      stepLabel: 'Step 2 of 3',
      title: 'Your Health, On Track.',
      subtitle:
          'Never miss a dose. Stay on top of your medication with smart reminders and easy tracking.',
      fallbackIcon: Icons.medication_outlined,
    ),
    OnboardingStep(
      stepLabel: 'Step 3 of 3',
      title: 'Take Your Pills on Time.',
      subtitle:
          'Smart reminders to help you stay consistent with your daily medication.',
      fallbackIcon: Icons.schedule_outlined,
    ),
  ];

  bool get _isLastStep => _currentIndex == _steps.length - 1;

  void _goToPage(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  void _onNext() {
    if (!_isLastStep) {
      _goToPage(_currentIndex + 1);
    }
  }

  void _onBack() {
    if (_currentIndex > 0) {
      _goToPage(_currentIndex - 1);
    }
  }

  void _onSkip() {
    _goToPage(_steps.length - 1);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            children: [
              _buildTopBar(),
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _steps.length,
                  onPageChanged: (index) =>
                      setState(() => _currentIndex = index),
                  itemBuilder: (context, index) =>
                      _OnboardingCard(step: _steps[index]),
                ),
              ),
              const SizedBox(height: 18),
              _buildPageIndicators(),
              const SizedBox(height: 36),
              _buildBottomActions(),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return SizedBox(
      height: 48,
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: _brandGreen,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.add_box_outlined,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            'Pill Track',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: _textPrimary,
            ),
          ),
          const Spacer(),
          if (!_isLastStep)
            TextButton(
              onPressed: _onSkip,
              child: const Text(
                'Skip',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: _textSecondary,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPageIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_steps.length, (index) {
        final isActive = index == _currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isActive ? 30 : 10,
          height: 10,
          decoration: BoxDecoration(
            color: isActive ? _brandGreen : _dotInactive,
            borderRadius: BorderRadius.circular(999),
          ),
        );
      }),
    );
  }

  Widget _buildBottomActions() {
    if (_isLastStep) {
      return Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 54,
            child: FilledButton(
              onPressed: () =>
                  Navigator.pushNamed(context, AppRoutes.createAccount),
              style: FilledButton.styleFrom(
                backgroundColor: _brandGreen,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Create Account',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward, size: 18),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Already have an account? ',
                style: TextStyle(fontSize: 14, color: _textSecondary),
              ),
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, AppRoutes.signIn),
                child: const Text(
                  'Sign In',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: _textPrimary,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    }

    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 54,
            child: OutlinedButton(
              onPressed: _currentIndex == 0 ? null : _onBack,
              style: OutlinedButton.styleFrom(
                backgroundColor: _backFill,
                disabledBackgroundColor: _backFill.withValues(alpha: 0.6),
                side: const BorderSide(color: _backBorder, width: 1.2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.arrow_back, size: 18, color: _textPrimary),
                  SizedBox(width: 8),
                  Text(
                    'Back',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: _textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: SizedBox(
            height: 54,
            child: FilledButton(
              onPressed: _onNext,
              style: FilledButton.styleFrom(
                backgroundColor: _brandGreen,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Next',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.arrow_forward, size: 18),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _OnboardingCard extends StatelessWidget {
  final OnboardingStep step;

  const _OnboardingCard({required this.step});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 28),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFE6ECE9), width: 1.2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.025),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: AspectRatio(
                  aspectRatio: 1.22,
                  child: Container(
                    color: const Color(0xFFEAF2EE),
                    alignment: Alignment.center,
                    child: Icon(
                      step.fallbackIcon,
                      size: 56,
                      color: const Color(0xFF0A6857),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                step.stepLabel,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF0A6857),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                step.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF141817),
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                step.subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15.5,
                  color: Color(0xFF4A524F),
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
