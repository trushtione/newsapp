import 'package:news_app/export.dart';
import 'package:news_app/features/data/repository/news_repository_impl.dart';
import 'package:news_app/features/domain/repository/news_repository.dart';
import 'package:news_app/features/presentation/blocs/news/news_bloc.dart';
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
      return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => RemoteArticleBloc()), 
        BlocProvider(create: (context) => BookmarkBloc()..add(FetchBookmarkedNews())),
        BlocProvider(create: (context) => NewsBloc(newsRepository: newsRepository)),
      ],

        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          darkTheme: ThemeData.dark(),
          themeMode: ThemeMode.system,
          home: Homepage(),
        ),
      );
    }
}