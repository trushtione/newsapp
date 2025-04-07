import 'package:news_app/export.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int currentIndex = 0;
  bool isBackSelected = false;

  final List<String> imagePaths = [
    'assets/onboarding1.png',
    'assets/onboarding2.png',
    'assets/onboarding3.png',
  ];

  final String titleText = 'Lorem Ipsum is simply\ndummy';
  final String descriptionText =
      'Lorem Ipsum is simply dummy text of the printing and typesetting industry.';

  void _nextPage() {
    setState(() {
      isBackSelected = false;
      if (currentIndex < imagePaths.length - 1) {
        currentIndex++;
      } else {
        Navigator.pushReplacementNamed(context, RoutesName.loginScreen);
        print("Get Started clicked");
      }
    });
  }

  void _previousPage() {
    if (currentIndex > 0) {
      setState(() {
        isBackSelected = true;
        currentIndex--;
      });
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
              child: Image.asset(
                imagePaths[currentIndex],
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
            Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          titleText,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textColor,
                          ),
                          textAlign: TextAlign.left,
                        ),
                        SizedBox(height: 10),
                        Text(
                          descriptionText,
                          style: TextStyle(
                              fontSize: 16, color: AppColors.textColor),
                          textAlign: TextAlign.left,
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: List.generate(
                            imagePaths.length,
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
                                  side:
                                      BorderSide(color: AppColors.backgroundColor),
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
                                currentIndex < imagePaths.length - 1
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
