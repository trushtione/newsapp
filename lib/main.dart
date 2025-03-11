import 'package:news_app/export.dart';
import 'package:news_app/features/data/repository/explore_repository_impl.dart';
import 'package:news_app/features/data/repository/news_repository_impl.dart';
import 'package:news_app/features/presentation/blocs/bookmark_list/bookmark_list_bloc.dart';
import 'package:news_app/features/presentation/blocs/bookmark_list/bookmark_list_event.dart';
import 'package:news_app/features/presentation/blocs/country/country_bloc.dart';
import 'package:news_app/features/presentation/blocs/country/country_event.dart';
import 'package:news_app/features/presentation/blocs/explore/explore_bloc.dart';
import 'package:news_app/features/presentation/blocs/explore/explore_event.dart';
import 'package:news_app/features/presentation/blocs/login/login_bloc.dart';
import 'package:news_app/features/presentation/blocs/news/news_bloc.dart';
import 'package:news_app/features/presentation/blocs/signup/signup_bloc.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp(
  ));}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    final newsRepository = NewsRepositoryImpl();
    final exploreRepository = ExploreRepositoryImpl();
      return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => RemoteArticleBloc()), 
        BlocProvider(create: (context) => BookmarkBloc()..add(FetchBookmarkedNews())),
        BlocProvider(create: (context) => NewsBloc(newsRepository: newsRepository)),
        BlocProvider(create: (context) => ExploreBloc(exploreRepository)..add(FetchExploreNews())),
        BlocProvider(
          create: (context) => SignupBloc(auth: FirebaseAuth.instance),
        ),
        BlocProvider(create: (context) => LoginBloc()),
        BlocProvider(create: (context) => CountryBloc()..add(FetchCountries())),
      ],

        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          darkTheme: ThemeData.dark(),
          themeMode: ThemeMode.system,
          home: SelectCountryScreen(),
        ),
      );
    }
}