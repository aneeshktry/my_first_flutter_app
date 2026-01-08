import 'package:flutter/material.dart';
import 'package:my_first_flutter_app/data/contants.dart';
import 'package:my_first_flutter_app/data/notifiers.dart';
import 'package:my_first_flutter_app/views/pages/settings_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'pages/profile_page.dart';
import 'widgets/navbar_widget.dart';
import 'pages/home_page.dart';


List<Widget> pages = [
  HomePage(),
  ProfilePage(),
];

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
          appBar: AppBar(
            title: Text('My First Flutter App'),
            centerTitle: true,
            actions: [
              IconButton(
                onPressed: () async {
                  isDarkModeNotifier.value = !isDarkModeNotifier.value;
                  final SharedPreferences prefs = await SharedPreferences.getInstance();
                  await prefs.setBool(KConstants.theamModeKey, isDarkModeNotifier.value);
                }, 
                icon: ValueListenableBuilder(
                  valueListenable: isDarkModeNotifier, 
                  builder: (context, isDarkMode, child) {
                  return Icon(
                    isDarkMode ? Icons.light_mode : Icons.dark_mode,
                  );
                }
                ),
              ),
              IconButton(
                onPressed: () {
                //Navigator.pushReplacement(context, newRoute) - to prevent going back
                Navigator.push(
                  context, MaterialPageRoute(
                  builder: (context) {
                    return SettingsPage(
                      title: 'Settings',
                      );
                  },
                )
                );
              }, 
              icon: Icon(Icons.settings),
              ),
            ],
          ),
          body: ValueListenableBuilder(
            valueListenable: selectedPageNotifier, 
            builder: (context, selectedPage, child) {
              return pages.elementAt(selectedPage);
          },
          ),
          bottomNavigationBar: NavbarWidget(),
        );
  }
}