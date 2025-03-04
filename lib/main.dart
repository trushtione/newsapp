import 'package:news_app/export.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  options : DefaultFirebaseOptions.currentPlatform;
  runApp(const MyApp(
  ));}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
      return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => NewsBloc()), 
        BlocProvider(create: (context) => BookmarkBloc()..add(FetchBookmarkedNews())),
      ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          darkTheme: ThemeData.dark(),
          themeMode: ThemeMode.system,
          home: SplashScreen(),
        ),
      );
    }
}