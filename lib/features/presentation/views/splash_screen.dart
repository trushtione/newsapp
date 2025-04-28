import 'package:news_app/core/app_strings/app_asset_strings.dart';
import 'package:news_app/core/app_strings/app_keys.dart';
import 'package:news_app/export.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(_controller);
    _controller.forward();

    Future.delayed(const Duration(seconds: 3), () async {
      final prefs = await SharedPreferences.getInstance();
      final onboardingDone = prefs.getBool(AppKeys.onboardingDone) ?? false;

      if (!mounted) return;

      if (onboardingDone) {
        Navigator.pushReplacementNamed(context, RoutesName.loginScreen);
      } else {
        Navigator.pushReplacementNamed(context, RoutesName.onboardingScreen);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Center(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Image.asset(AppAssetStrings.frameImage),
          ),
        ),
      ),
    );
  }
}
