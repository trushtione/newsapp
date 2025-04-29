import 'package:news_app/export.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthLoggedOut) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            RoutesName.loginScreen,
            (route) => false,
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        appBar: AppBar(
          backgroundColor: AppColors.backgroundColor,
          title: const Text(
            'Settings',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: SafeArea(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 8),
            children: [
              ListTile(
                leading: Image.asset(
                  AppAssetStrings.notificationIcon,
                  color: isDarkMode
                      ? AppColors.backgroundColor
                      : AppColors.textColor,
                ),
                title: Text(AppStrings.notification),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.pushNamed(
                      context, RoutesName.notificationPage);
                },
              ),
              ListTile(
                leading: Image.asset(
                  AppAssetStrings.securityIcon,
                  color: isDarkMode
                      ? AppColors.backgroundColor
                      : AppColors.textColor,
                ),
                title: Text(AppStrings.security),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  CustomSnackBar.show(
                    context: context,
                    message: AppStrings.comingSoon,
                    backgroundColor: AppColors.backgroundColor,
                    textColor: AppColors.textColor,
                  );
                },
              ),
              ListTile(
                leading: Image.asset(
                  AppAssetStrings.helpIcon,
                  color: isDarkMode
                      ? AppColors.backgroundColor
                      : AppColors.textColor,
                ),
                title: Text(AppStrings.help),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  CustomSnackBar.show(
                    context: context,
                    message: AppStrings.comingSoon,
                    backgroundColor: AppColors.backgroundColor,
                    textColor: AppColors.textColor,
                  );
                },
              ),
              SwitchListTile(
                secondary: Image.asset(
                  AppAssetStrings.darkModeIcon,
                  color: isDarkMode
                      ? AppColors.backgroundColor
                      : AppColors.textColor,
                ),
                title: Text(AppStrings.darkMode),
                value: isDarkMode,
                onChanged: (bool value) {
                  setState(() {
                    isDarkMode = value;
                    if (isDarkMode) {
                      ThemeMode.dark;
                    } else {
                      ThemeMode.light;
                    }
                  });
                },
              ),
              ListTile(
                leading: Image.asset(
                  AppAssetStrings.logoutIcon,
                  color: isDarkMode
                      ? AppColors.backgroundColor
                      : AppColors.textColor,
                ),
                title: Text(AppStrings.logout),
                onTap: () {
                  context.read<AuthBloc>().add(AuthLogoutRequested());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
