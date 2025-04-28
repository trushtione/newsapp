import 'package:news_app/core/app_strings/app_asset_strings.dart';
import 'package:news_app/core/app_strings/app_keys.dart';
import 'package:news_app/core/app_strings/app_strings.dart';
import 'package:news_app/export.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int currentIndex = 0;
  bool isBackSelected = false;

  final List<Map<String, String>> onboardingData = [
    {
      'image': AppAssetStrings.onboarding1,
      'title': AppStrings.loremIpsumTitle,
      'description': AppStrings.loremIpsumDescription,
    },
    {
      'image': AppAssetStrings.onboarding2,
      'title': AppStrings.personalizedTopics,
      'description': AppStrings.followFavoriteTopics,
    },
    {
      'image': AppAssetStrings.onboarding3,
      'title': AppStrings.breakingAlerts,
      'description': AppStrings.breakingAlertsDescription,
    },
  ];

  final PageController _pageController = PageController();

  void _nextPage() async {
    isBackSelected = false;
    if (currentIndex < onboardingData.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(AppKeys.onboardingDone, true);
      Navigator.pushReplacementNamed(context, RoutesName.loginScreen);
    }
  }

  void _previousPage() {
    if (currentIndex > 0) {
      isBackSelected = true;
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              flex: 5,
              child: PageView.builder(
                controller: _pageController,
                itemCount: onboardingData.length,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  final data = onboardingData[index];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        flex: 3,
                        child: Image.asset(
                          data['image']!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                data['title']!,
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textColor,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                data['description']!,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: AppColors.textColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: List.generate(
                      onboardingData.length,
                          (dotIndex) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: currentIndex == dotIndex
                                ? AppColors.primaryColor
                                : AppColors.subTextColor,
                          ),
                        ),
                      ),
                    ),
                  ),

                  Row(
                    children: [
                      if (currentIndex > 0) ...[
                        ElevatedButton(
                          onPressed: _previousPage,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isBackSelected
                                ? AppColors.primaryColor
                                : AppColors.backgroundColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                            minimumSize: const Size(100, 50),
                          ),
                          child: Text(
                            AppStrings.back,
                            style: TextStyle(
                              color: isBackSelected
                                  ? AppColors.backgroundColor
                                  : AppColors.lightGrey,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                      ],
                      ElevatedButton(
                        onPressed: _nextPage,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isBackSelected
                              ? AppColors.backgroundColor
                              : AppColors.primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                          minimumSize: const Size(150, 50),
                        ),
                        child: Text(
                          currentIndex < onboardingData.length - 1
                              ? AppStrings.next
                              : AppStrings.getStarted,
                          style: TextStyle(
                            color: isBackSelected
                                ? AppColors.textColor
                                : AppColors.backgroundColor,
                          ),
                        ),
                      ),
                    ],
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
