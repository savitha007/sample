import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';

class _OnboardingPageData {
  const _OnboardingPageData({
    required this.icon,
    required this.title,
    required this.description,
    required this.badgeLabel,
  });

  final IconData icon;
  final String title;
  final String description;
  final String badgeLabel;
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.onComplete});

  final VoidCallback onComplete;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  static const List<_OnboardingPageData> _pages = [
    _OnboardingPageData(
      icon: Icons.medical_services_outlined,
      badgeLabel: 'Therapy Centres',
      title: 'Find trusted therapy centres',
      description:
          'Discover nearby speech, occupational, and behavioral therapy centres tailored to your child’s unique needs.',
    ),
    _OnboardingPageData(
      icon: Icons.school_outlined,
      badgeLabel: 'Special Schools',
      title: 'Explore special schools',
      description:
          'Compare inclusive classrooms, individualized education programs, and supportive learning environments.',
    ),
    _OnboardingPageData(
      icon: Icons.groups_outlined,
      badgeLabel: 'Support Groups',
      title: 'Connect with support groups',
      description:
          'Meet local families, share experiences, and find encouraging parent and caregiver communities.',
    ),
  ];

  bool get _isLastPage => _currentIndex == _pages.length - 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_isLastPage) {
      widget.onComplete();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  void _previousPage() {
    if (_currentIndex == 0) return;
    _pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.spaceLg),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.favorite_rounded, color: colors.primary, size: 22),
                      const SizedBox(width: AppConstants.spaceSm),
                      Text(
                        AppConstants.appName,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      if (!_isLastPage)
                        TextButton(
                          onPressed: widget.onComplete,
                          child: const Text('Skip'),
                        ),
                    ],
                  ),
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: _pages.length,
                      onPageChanged: (index) => setState(() => _currentIndex = index),
                      itemBuilder: (context, index) {
                        final page = _pages[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppConstants.spaceSm,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 120,
                                height: 120,
                                decoration: BoxDecoration(
                                  color: colors.primaryContainer,
                                  borderRadius: BorderRadius.circular(36),
                                ),
                                child: Icon(
                                  page.icon,
                                  size: 56,
                                  color: colors.onPrimaryContainer,
                                ),
                              ),
                              const SizedBox(height: AppConstants.spaceLg),
                              Chip(
                                label: Text(page.badgeLabel),
                                side: BorderSide.none,
                                backgroundColor: colors.secondaryContainer,
                                labelStyle: theme.textTheme.labelMedium?.copyWith(
                                  color: colors.onSecondaryContainer,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: AppConstants.spaceMd),
                              Text(
                                page.title,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: AppConstants.spaceSm),
                              Text(
                                page.description,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: AppConstants.spaceMd),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (int i = 0; i < _pages.length; i++)
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: _currentIndex == i ? 28 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: _currentIndex == i
                                ? colors.primary
                                : colors.outlineVariant,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppConstants.spaceLg),
                  Row(
                    children: [
                      if (_currentIndex > 0) ...[
                        OutlinedButton(
                          onPressed: _previousPage,
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(0, 48),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(AppConstants.radiusMd),
                            ),
                          ),
                          child: const Text('Back'),
                        ),
                        const SizedBox(width: AppConstants.spaceMd),
                      ],
                      Expanded(
                        child: FilledButton(
                          onPressed: _nextPage,
                          child: Text(_isLastPage ? 'Get Started' : 'Next'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
