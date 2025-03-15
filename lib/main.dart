import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/blocs/choose_topics/choose_topics_bloc.dart';
import 'package:news_app/features/presentation/blocs/news_sources/news_source_bloc.dart';
import 'package:news_app/features/presentation/blocs/profile/profile_bloc.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    final newsRepository = NewsRepositoryImpl();
    final exploreRepository = ExploreRepositoryImpl();
    final notificationRepository = NotificationRepositoryImpl();
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => RemoteArticleBloc()),
        BlocProvider(
            create: (context) => BookmarkBloc()..add(FetchBookmarkedNews())),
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
        BlocProvider(
            create: (context) => ChooseTopicsBloc()),
            BlocProvider(
      create: (context) => NewsSourceBloc()..add(LoadNewsSources())),
      BlocProvider(
        create: (context) => ProfileBloc()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        darkTheme: ThemeData.dark(),
        themeMode: ThemeMode.system,
        home: FillProfileScreen(),
      ),
    );
  }
}
