import 'package:news_app/export.dart';

class CongratulationsScreen extends StatelessWidget {
  const CongratulationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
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
              const SizedBox(height: 40),
              CustomButton(
                  text: "Go to Homepage",
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginScreen(),
                      ),
                    );
                  }),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
