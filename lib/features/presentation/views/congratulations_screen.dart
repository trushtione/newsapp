import 'package:news_app/core/app_strings/app_asset_strings.dart';
import 'package:news_app/core/app_strings/app_strings.dart';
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
                  AppAssetStrings.frame1,
                  width: 400,
                  height: 400,
                ),
              ),
              SafeArea(
                child: CustomButton(
                    text: AppStrings.goToHomePage,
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
