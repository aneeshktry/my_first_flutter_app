import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_first_flutter_app/data/notifiers.dart';
//import 'package:my_first_flutter_app/views/pages/welcome_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.0),
      child: Column(
        //mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 60.0,
            backgroundImage: AssetImage('assets/images/images.jpeg'),
          ),
          ListTile(title: Text('Logout'),
          onTap: () {
            selectedPageNotifier.value = 0;
            FirebaseAuth.instance.signOut();
            // Navigator.pushReplacement(
            //       context, MaterialPageRoute(
            //       builder: (context) {
            //         return WelcomePage();
            //       },
            //     )
            //     );
          },
          ),
          
        ],
      ),
    );
  }
}