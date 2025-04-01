import 'package:news_app/config/routes/routes.dart';
import 'package:news_app/export.dart';
import 'package:news_app/features/presentation/blocs/comment/comments_bloc.dart';
import 'package:news_app/features/presentation/blocs/create_news/create_news_bloc.dart';
import 'package:news_app/features/presentation/blocs/details/details_bloc.dart';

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
        darkTheme: ThemeData.dark(),
        themeMode: ThemeMode.system,
        initialRoute: RoutesName.verificationScreen,
        onGenerateRoute: Routes.generateRoute,
      ),
    );
  }
}
