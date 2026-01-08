import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:my_first_flutter_app/views/pages/login_page.dart';
import 'package:my_first_flutter_app/views/pages/onboarding_page.dart';
//import 'package:my_first_flutter_app/views/widgets/hero_widget.dart';

//import '../widget_tree.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //HeroWidget(),
                Lottie.asset(
                  'assets/lotties/welcome.json',
                  height: 400.0,
                ),
                FittedBox(
                  child: Text(
                    'Welcome to My First Flutter App!',
                    style: TextStyle(
                      fontSize: 40.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                      letterSpacing: 10.0,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: 20.0),
                FilledButton(
                  onPressed: () {
                  Navigator.push(
                      context, MaterialPageRoute(
                      builder: (context) {
                        //return WidgetTree();
                        return OnboardingPage(title: 'Register',);
                      },
                    )
                    );
                 }, 
                 style: FilledButton.styleFrom(
                  minimumSize: Size(double.infinity, 50.0),
                 ),
                child: Text('Get Started')
                ),
                TextButton(
                  onPressed: () {
                  Navigator.pushReplacement(
                      context, MaterialPageRoute(
                      builder: (context) {
                        //return WidgetTree();
                        return LoginPage(title: 'Log In',);
                      },
                    )
                    );
                 }, 
                 style: FilledButton.styleFrom(
                  minimumSize: Size(double.infinity, 50.0),
                 ),
                child: Text('Log In')
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}