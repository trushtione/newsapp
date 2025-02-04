import 'package:flutter/material.dart';
import 'package:news_app/features/presentation/views/signup_screen.dart';


class Onboarding_Screen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<Onboarding_Screen> {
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
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => signup_screen()),
        );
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
      
      body: Column(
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
                          color: Colors.black87,
                        ),
                        textAlign: TextAlign.left, 
                      ),
                      SizedBox(height: 10),
                      Text(
                        descriptionText,
                        style: TextStyle(fontSize: 16, color: Colors.black54),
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
                            padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: currentIndex == index
                                    ? const Color(0xFF1877F2)
                                    : Colors.grey,
                              ),
                            ),
                          ),
                        ),
                      ),
                     
                      Row(
                        children: [
                          ElevatedButton(
                            onPressed: currentIndex > 0 ? _previousPage : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isBackSelected
                                  ? Color(0xFF1877F2)
                                  : Colors.white, 
                              side: BorderSide(color: Colors.grey),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6), 
                              ),
                              minimumSize: Size(100, 50),
                            ),
                            child: Text(
                              'Back',
                              style: TextStyle(
                                color: isBackSelected
                                    ? Colors.white
                                    : Colors.black, 
                              ),
                            ),
                          ),
                          SizedBox(width: 8), 
                          ElevatedButton(
                            onPressed: _nextPage,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isBackSelected
                                  ? Colors.white
                                  : Color(0xFF1877F2), 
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
                                    ? Colors.black
                                    : Colors.white, 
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
    );
  }
}
