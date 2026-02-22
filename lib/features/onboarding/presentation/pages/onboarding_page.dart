import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnBoardingSlides extends StatelessWidget {
  final String title;
  final String imgPath;
  final String description;

  const OnBoardingSlides({
    super.key,
    required this.title,
    required this.imgPath,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(40),

      child: Column(
        children: [
          SizedBox(height: 250, width: 250, child: Image.asset(imgPath)),
          const SizedBox(height: 40),
          Text(
            title,
            style: theme.textTheme.headlineLarge?.copyWith(
              color: theme.colorScheme.onSurface,
              fontWeight: FontWeight.bold,
              fontSize: 24,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            description,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurface,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  // Yeh controller swipe aur button click ko handle karta hai
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Hamara English Data (Yahan apni SVGs ke exact naam daalna)
  final List<Map<String, String>> onboardingData = [
    {
      "title": "Find Your Silent Phone",
      "description":
          "Misplaced your phone on silent mode? Send a secure SMS code to make it ring at maximum volume instantly.",
      "image": "assets/images/calling-animate.png",
    },
    {
      "title": "Smart Snatch Protection",
      "description":
          "Advanced motion sensors instantly lock your screen if someone tries to snatch your device from your hands.",
      "image": "assets/images/smart_snatch.png",
    },
    {
      "title": "Outsmart the Thieves",
      "description":
          "Thieves turn off phones to stop tracking. Our Fake Shutdown keeps your device alive and broadcasts its location silently.",
      "image": "assets/images/fs.png",
    },
    {
      "title": "Let's Get Secured",
      "description":
          "To provide absolute security, the app requires a few essential permissions. Your data remains completely encrypted and safe.",
      "image": "assets/svg/smart_snatch.svg",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // 1. PAGE VIEW (Swiping Area)
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (value) {
                  setState(() {
                    _currentPage =
                        value; // Jab user swipe kare toh dot update ho
                  });
                },
                itemCount: onboardingData.length,
                itemBuilder: (context, index) {
                  // YAHAN TUMHARA WIDGET CALL HO RAHA HAI
                  return OnBoardingSlides(
                    title: onboardingData[index]["title"]!,
                    description: onboardingData[index]["description"]!,
                    imgPath: onboardingData[index]["image"]!,
                  );
                },
              ),
            ),

            // 2. BOTTOM CONTROLS (Dots aur Next Button)
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Dot Indicators Loop
                  Row(
                    children: List.generate(
                      onboardingData.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.only(right: 8),
                        height: 8,
                        width: _currentPage == index
                            ? 24
                            : 8, // Active dot thora lamba hoga
                        decoration: BoxDecoration(
                          color: _currentPage == index
                              ? theme
                                    .colorScheme
                                    .primary // Active Color
                              : theme.colorScheme.primary.withOpacity(
                                  0.2,
                                ), // Inactive Color
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),

                  // Next / Get Started Button
                  ElevatedButton(
                    onPressed: () {
                      if (_currentPage == onboardingData.length - 1) {
                      } else {
                        // Agli slide par jao
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeIn,
                        );
                      }
                    },
                    child: Text(
                      _currentPage == onboardingData.length - 1
                          ? "Get Started"
                          : "Next",
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
