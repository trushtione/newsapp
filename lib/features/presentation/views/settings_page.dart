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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
