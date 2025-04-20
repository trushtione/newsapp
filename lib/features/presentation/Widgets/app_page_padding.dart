import 'package:news_app/export.dart';

class AppPagePadding extends StatelessWidget {
  final Widget child;

  const AppPagePadding({required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: child,
    );
  }
}
