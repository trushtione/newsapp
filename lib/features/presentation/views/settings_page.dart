import 'package:flutter/material.dart';
import 'package:news_app/features/presentation/views/notification_page.dart';
import 'package:news_app/features/presentation/views/home_page.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool isDarkMode = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Settings'),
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
            leading: Image.asset('assets/notification.png'),
            title: const Text('Notification'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>  Notification_Page(),
                ),
              );
            },
          ),
          ListTile(
            leading: Image.asset('assets/security.png'),
            title: const Text('Security'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {},
          ),
          ListTile(
            leading: Image.asset('assets/help.png'),
            title: const Text('Help'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {},
          ),
          SwitchListTile(
            secondary: Image.asset('assets/darkmode.png'),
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
            leading: Image.asset('assets/logout.png'),
            title: const Text('Logout'),
            onTap: () {},
          ),
        ],
      ),
    ),
    );
  }
}
