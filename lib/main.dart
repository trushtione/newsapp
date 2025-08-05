import 'package:news_app/config/routes/routes.dart';
import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/blocs/comment/comments_bloc.dart';
import 'package:news_app/features/presentation/blocs/details/details_bloc.dart';
import 'package:news_app/features/data/repository/bookmark_repository_impl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Supabase.initialize(
    url: 'https://idsfrcrrdlnkuoirclpm.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imlkc2ZyY3JyZGxua3VvaXJjbHBtIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDM2NTgxODIsImV4cCI6MjA1OTIzNDE4Mn0.SnXSDJQ7kZqTi7kZHJ8f77tR6tJb2hYnYA7r9K8IcC8',
  );
  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool onboardingDone = prefs.getBool('onboarding_done') ?? false;

  runApp(MyApp(onboardingDone: onboardingDone));
}

class MyApp extends StatelessWidget {
  final bool onboardingDone;

  const MyApp({super.key, required this.onboardingDone});
  @override
  Widget build(BuildContext context) {
    final newsRepository = NewsRepositoryImpl();
    final exploreRepository = ExploreRepositoryImpl();
    final notificationRepository = NotificationRepositoryImpl();
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => RemoteArticleBloc()),
        BlocProvider(
            create: (context) =>
                BookmarkBloc(repository: BookmarkRepositoryImpl())
                  ..add(FetchBookmarkedNews())),
        BlocProvider(
            create: (context) => NewsBloc(newsRepository: newsRepository)),
        BlocProvider(
            create: (context) =>
                ExploreBloc(exploreRepository)..add(FetchExploreNews())),
        BlocProvider(create: (context) => AuthBloc()),
        BlocProvider(create: (context) => CountryBloc()..add(FetchCountries())),
        BlocProvider(
            lazy: false,
            create: (context) =>
                NotificationBloc(notificationRepository: notificationRepository)
                  ..add(FetchNotifications())),
        BlocProvider(
            create: (context) => NotificationBloc(
                notificationRepository: notificationRepository)),
        BlocProvider(
            create: (context) =>
                AuthVerificationBloc(authRepository: AuthRepository())),
        BlocProvider(create: (context) => ChooseTopicsBloc()),
        BlocProvider(
            create: (context) => NewsSourceBloc()..add(LoadNewsSources())),
        BlocProvider(create: (context) => ProfileBloc()),
        BlocProvider(create: (context) => SearchBloc(SearchRepository())),
        BlocProvider(
            create: (context) => AuthorProfileBloc(AuthorProfileRepository())),
        BlocProvider(create: (context) => CommentsBloc()),
        BlocProvider(create: (context) => DetailsBloc()),
        BlocProvider(create: (context) => CreateNewsBloc()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          appBarTheme: const AppBarTheme(
            elevation: 0,
            scrolledUnderElevation: 0,
            surfaceTintColor: Colors.transparent,
            backgroundColor: Colors.transparent,
          ),
        ),
        darkTheme: ThemeData.dark().copyWith(
          appBarTheme: const AppBarTheme(
            elevation: 0,
            scrolledUnderElevation: 0,
            surfaceTintColor: Colors.transparent,
            backgroundColor: Colors.transparent,
          ),
        ),
        themeMode: ThemeMode.system,
        initialRoute: RoutesName.splashScreen,
        onGenerateRoute: Routes.generateRoute,
      ),
    );
  }
}
