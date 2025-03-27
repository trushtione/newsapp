import 'package:news_app/export.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
    if (mounted) {
      Navigator.pushReplacementNamed(context, RoutesName.onboardingScreen);
    }
  });
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea( 
        child: Center(
          child: Image.asset('assets/frame.png'),
        ),
      ),
    );
  }
}