import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
//import 'package:my_first_flutter_app/views/pages/login_page.dart';
import 'package:my_first_flutter_app/views/pages/signup_page.dart';
//import 'package:my_first_flutter_app/views/widget_tree.dart';
//import 'package:my_first_flutter_app/views/widgets/hero_widget.dart';



class OnboardingPage extends StatelessWidget {
  const OnboardingPage(
    {
      super.key,
      required this.title,
    }
  );

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        //rtitle: Text('Login'),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //HeroWidget(title: widget.title,),
                Lottie.asset(
                  'assets/lotties/hi.json',
                  height: 400.0,
                ),
                SizedBox(height: 20.0,),
                Text("Learning flutter is fun!",style: TextStyle(
                      fontSize: 40.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                      letterSpacing: 10.0,
                    ),
                    textAlign: TextAlign.center,
                    ),
                SizedBox(height: 20.0,),
                FilledButton(
                  onPressed: () {
                    Navigator.push(
                      context, MaterialPageRoute(
                      builder: (context) {
                        //return WidgetTree();
                        return SignUpPage();
                      },
                    )
                    );
                 }, 
                 style: FilledButton.styleFrom(
                  minimumSize: Size(double.infinity, 50.0),
                 ),
                child: Text(title),
                ),
                SizedBox(height: 50.0),
              ],
            ),
          ),
        ),
      )
    );
  }
}