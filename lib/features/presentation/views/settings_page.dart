import 'package:news_app/core/app_strings/app_asset_strings.dart';
import 'package:news_app/core/app_strings/app_strings.dart';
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
<<<<<<< HEAD
        backgroundColor: AppColors.backgroundColor,
        body: SafeArea(
          child: Column(
            children: [
              AppPagePadding(
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    Expanded(
                      child: Center(
                        child: const Text(
                          'Settings',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
              Expanded(
                child: AppPagePadding(
                  child: ListView(
                    children: [
                      ListTile(
                        leading: Image.asset(
                          'assets/notification.png',
                          color: isDarkMode ? AppColors.backgroundColor : AppColors.textColor,
                        ),
                        title: const Text('Notification'),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () {
                          Navigator.pushNamed(
                              context, RoutesName.notificationPage);
                        },
                      ),
                      ListTile(
                        leading: Image.asset(
                          'assets/security.png',
                          color: isDarkMode ? AppColors.backgroundColor : AppColors.textColor,
                        ),
                        title: const Text('Security'),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Coming soon'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        },
                      ),
                      ListTile(
                        leading: Image.asset(
                          'assets/help.png',
                          color: isDarkMode ? AppColors.backgroundColor : AppColors.textColor,
                        ),
                        title: const Text('Help'),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Coming soon'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        },
                      ),
                      SwitchListTile(
                        secondary: Image.asset(
                          'assets/darkmode.png',
                          color: isDarkMode ? AppColors.backgroundColor : AppColors.textColor,
                        ),
                        title: const Text('Dark Mode'),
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
                          'assets/logout.png',
                          color: isDarkMode ? AppColors.backgroundColor : AppColors.textColor,
                        ),
                        title: const Text('Logout'),
                        onTap: () {
                          context.read<AuthBloc>().add(AuthLogoutRequested());
                        },
                      ),
                    ],
                  ),
                ),
=======
          backgroundColor: AppColors.backgroundColor,
          appBar: AppBar(
            backgroundColor: AppColors.backgroundColor,
            title: Text(AppStrings.settings),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              ListTile(
                leading: Image.asset(
                  AppAssetStrings.notificationIcon,
                  color: isDarkMode ? Colors.white : Colors.black,
                ),
                title: Text(AppStrings.notification),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.pushReplacementNamed(
                      context, RoutesName.notificationPage);
                },
              ),
              ListTile(
                leading: Image.asset(
                  AppAssetStrings.securityIcon,
                  color: isDarkMode ? Colors.white : Colors.black,
                ),
                title: Text(AppStrings.security),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(AppStrings.comingSoon),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
              ),
              ListTile(
                leading: Image.asset(
                  AppAssetStrings.helpIcon,
                  color: isDarkMode ? Colors.white : Colors.black,
                ),
                title: Text(AppStrings.help),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(AppStrings.comingSoon),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
              ),
              SwitchListTile(
                secondary: Image.asset(
                  AppAssetStrings.darkModeIcon,
                  color: isDarkMode ? Colors.white : Colors.black,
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
                  color: isDarkMode ? Colors.white : Colors.black,
                ),
                title: Text(AppStrings.logout),
                onTap: () {
                  context.read<AuthBloc>().add(AuthLogoutRequested());
                },
>>>>>>> a14ac6982e203076df8cdbe2bfc03de29c9ea0de
              ),
            ],
          ),
        ),
<<<<<<< HEAD
      ),
=======
>>>>>>> a14ac6982e203076df8cdbe2bfc03de29c9ea0de
    );
  }
}
