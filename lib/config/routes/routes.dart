import 'package:news_app/export.dart';


class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings)
 {
    switch (settings.name) {
      case RoutesName.splashScreen:
        return MaterialPageRoute(builder: (_) => SplashScreen());
      case RoutesName.onboardingScreen:
        return MaterialPageRoute(builder: (_) => OnboardingScreen());
      case RoutesName.loginScreen:
        return MaterialPageRoute(builder: (_) => LoginScreen());
      case RoutesName.signupScreen:
        return MaterialPageRoute(builder: (_) => SignupScreen());
      case RoutesName.homepage:
        return MaterialPageRoute(builder: (_) => Homepage());
      case RoutesName.authorProfilePage:
        return MaterialPageRoute(builder: (_) => AuthorProfilePage());
      case RoutesName.profileScreen:
        return MaterialPageRoute(builder: (_) => ProfileScreen());
      case RoutesName.bookmarkPage:
        return MaterialPageRoute(builder: (_) => BookmarkPage());
      case RoutesName.chooseTopicsScreen:
        return MaterialPageRoute(builder: (_) => ChooseTopicsScreen());
      case RoutesName.commentsPage:
        return MaterialPageRoute(builder: (_) => CommentsPage());
      case RoutesName.congratulationsScreen:
        return MaterialPageRoute(builder: (_) => CongratulationsScreen());
      case RoutesName.createNewsPage:
        return MaterialPageRoute(builder: (_) => CreateNewsPage());
      case RoutesName.newsScreen:
      final article = settings.arguments as NewsArticle;
        return MaterialPageRoute(builder: (_) => NewsScreen(article: article));
      case RoutesName.editprofilePage:
        return MaterialPageRoute(builder: (_) => EditprofilePage());
      case RoutesName.explorePage:
        return MaterialPageRoute(builder: (_) => ExplorePage());
      case RoutesName.fillProfileScreen:
        return MaterialPageRoute(builder: (_) => FillProfileScreen());
      case RoutesName.forgotPasswordScreen:
        return MaterialPageRoute(builder: (_) => ForgotPasswordScreen());
      case RoutesName.newsSourceScreen:
        return MaterialPageRoute(builder: (_) => NewsSourceScreen());
      case RoutesName.notificationPage:
        return MaterialPageRoute(builder: (_) => NotificationPage());
      case RoutesName.resetPasswordScreen:
        return MaterialPageRoute(builder: (_) => ResetPasswordScreen());
      case RoutesName.searchByAuthorPage:
        return MaterialPageRoute(builder: (_) => SearchByAuthorPage());
      case RoutesName.searchByNewsPage:
        return MaterialPageRoute(builder: (_) => SearchByNewsPage());
      case RoutesName.searchByTopicsPage:
        return MaterialPageRoute(builder: (_) => SearchByTopicsPage());
      case RoutesName.selectCountryScreen:
        return MaterialPageRoute(builder: (_) => SelectCountryScreen());
      case RoutesName.settingsPage:
        return MaterialPageRoute(builder: (_) => SettingsPage());
      case RoutesName.trendingNewsPage:
        return MaterialPageRoute(builder: (_) => TrendingNewsPage());
      case RoutesName.verificationScreen:
        return MaterialPageRoute(builder: (_) => VerificationScreen(verificationId: '', phoneNumber: '',));
      case RoutesName.latestNewsPage:
        return MaterialPageRoute(builder: (_) => LatestNewsPage());
     
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(body: Center(child: Text("No route found"))),
        );
    }
  }
}