import 'package:news_app/export.dart';

class CongratulationsScreen extends StatelessWidget {
  const CongratulationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: AppPagePadding(
        child: Center(
          child: Column(
            children: [
              Expanded(
                child: Image.asset(
                  'assets/frame1.png',
                  width: 400,
                  height: 400,
                ),
              ),
              SafeArea(
                child: CustomButton(
                    text: "Go to Homepage",
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, RoutesName.homepage);
                    }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
