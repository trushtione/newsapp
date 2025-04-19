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
      'image': 'assets/onboarding1.png',
      'title': 'Lorem Ipsum is simply\ndummy',
      'description': 'Lorem Ipsum is simply dummy text of the printing and typesetting industry.',
    },
    {
      'image': 'assets/onboarding2.png',
      'title': 'Personalized Topics',
      'description': 'Follow your favorite topics and authors.',
    },
    {
      'image': 'assets/onboarding3.png',
      'title': 'Breaking Alerts',
      'description': 'Receive notifications when major news breaks.',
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
      await prefs.setBool('onboarding_done', true);

      Navigator.pushReplacementNamed(context, RoutesName.loginScreen);
      print("Get Started clicked");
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
              flex: 3,
              child: PageView.builder(
                controller: _pageController,
                itemCount: onboardingData.length,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Image.asset(
                    onboardingData[index]['image']!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  );
                },
              ),
            ),
            Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          onboardingData[currentIndex]['title']!,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textColor,
                          ),
                          textAlign: TextAlign.left,
                        ),
                        SizedBox(height: 10),
                        Text(
                          onboardingData[currentIndex]['description']!,
                          style: TextStyle(
                            fontSize: 16,
                            color: AppColors.textColor,
                          ),
                          textAlign: TextAlign.left,
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: List.generate(
                            onboardingData.length,
                            (index) => Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 4.0),
                              child: Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: currentIndex == index
                                      ? AppColors.primaryColor
                                      : AppColors.subTextColor,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            if (currentIndex > 0)
                              ElevatedButton(
                                onPressed: _previousPage,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: isBackSelected
                                      ? AppColors.primaryColor
                                      : AppColors.backgroundColor,
                                  side: BorderSide(
                                      color: AppColors.backgroundColor),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  minimumSize: Size(100, 50),
                                ),
                                child: Text(
                                  'Back',
                                  style: TextStyle(
                                    color: isBackSelected
                                        ? AppColors.backgroundColor
                                        : AppColors.lightGrey,
                                  ),
                                ),
                              ),
                            SizedBox(width: currentIndex > 0 ? 8 : 0),
                            ElevatedButton(
                              onPressed: _nextPage,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isBackSelected
                                    ? AppColors.backgroundColor
                                    : AppColors.primaryColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                minimumSize: Size(150, 50),
                              ),
                              child: Text(
                                currentIndex < onboardingData.length - 1
                                    ? 'Next'
                                    : 'Get Started',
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
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
