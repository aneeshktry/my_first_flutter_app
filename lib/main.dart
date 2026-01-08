//import 'package:english_words/english_words.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_first_flutter_app/data/contants.dart';
import 'package:my_first_flutter_app/data/notifiers.dart';
import 'package:my_first_flutter_app/views/pages/home_page.dart';
import 'package:my_first_flutter_app/views/pages/welcome_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
//import 'views/widget_tree.dart';
//import 'package:flutter/rendering.dart';
//import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);
  runApp(const MyApp());
}

class MyApp extends StatefulWidget  {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  @override
  void initState(){
    initTheamMode();
    super.initState();
  }
  
  void initTheamMode() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final bool? repeat = prefs.getBool(KConstants.theamModeKey);
    isDarkModeNotifier.value = repeat ?? false;
  }

  @override
  Widget build(BuildContext context) {
     return ValueListenableBuilder(
      valueListenable: isDarkModeNotifier, 
      builder: (context, isDarkMode, child) {
       return  MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.teal,
            brightness: isDarkMode? Brightness.dark : Brightness.light,
          ),
        ),
        //home: WidgetTree(),
        //home: FirebaseAuth.instance.currentUser != null ? WelcomePage() : HomePage(),
        home: StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          if (snapshot.data != null) {
            return const WelcomePage();
          }
          return const HomePage();
        },
      ),
     );
      },
     );
  }
  
}



// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//     @override
//     Widget build(BuildContext context) {
//       return MaterialApp(
//         debugShowCheckedModeBanner: false,
//         theme: ThemeData(
//           colorScheme: ColorScheme.fromSeed(
//             seedColor: Colors.teal,
//             brightness: Brightness.dark,
//           ),
//         ),
//         home: MyHomePage()
//       );
//     }
// }

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key});

//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {

//   int currentIndex = 0;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//           appBar: AppBar(
//             title: Text('My First Flutter App'),
//             centerTitle: true,
            //leading: Icon(Icons.login),
            // actions: [
            //   Text('Action 1'),
            //   Icon(Icons.logout),
            // ],
            // backgroundColor: Colors.teal,
          // ),
          // body: currentIndex == 0
          //     ? Center(
          //         child: Text(
          //           'Home Page',
          //           style: TextStyle(fontSize: 24),
          //         ),
          //       )
          //     : Center(
          //         child: Text(
          //           'Profile Page',
          //           style: TextStyle(fontSize: 24),
          //         ),
          //       ),
          // drawer: Drawer(
          //   child: Column(
          //     children: [
          //       // DrawerHeader(child: Text('Header'),
          //       // ),
          //       ListTile(
          //         title: Text('Hello Drawer!'),
          //       ),
          //     ],
          //   ),
          // ),
          // floatingActionButton: Column(
          //   mainAxisSize: MainAxisSize.min,
          //   children: [
          //     FloatingActionButton(
          //       onPressed: () {
          //         // Add your onPressed code here!
          //       },
          //       child: Icon(Icons.add),
          //     ),
          //     SizedBox(height: 10.0),
          //     FloatingActionButton(
          //       onPressed: () {
          //         // Add your onPressed code here!
          //       },
          //       child: Icon(Icons.add),
          //     ),
          //   ],
          // ), 
//           bottomNavigationBar: NavigationBar(
//             destinations: [
//               NavigationDestination(
//                 icon: Icon(Icons.home),
//                 label: 'Home',
//               ),
//               NavigationDestination(
//                 icon: Icon(Icons.person),
//                 label: 'Profile',
//               ),
//             ],
//             onDestinationSelected: (int value) {
//               setState(() {
//                 currentIndex = value;
//               });
//             },
//             selectedIndex: currentIndex,
//           ),
//         );
//   }
// }