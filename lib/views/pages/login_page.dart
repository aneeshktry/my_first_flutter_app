import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:my_first_flutter_app/views/widget_tree.dart';
//import 'package:my_first_flutter_app/views/widgets/hero_widget.dart';



class LoginPage extends StatefulWidget {
  const LoginPage(
    {
      super.key,
      required this.title,
    }
  );

  final String title;
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController controllerUsername = TextEditingController();
  TextEditingController controllerPW= TextEditingController();

  // String confirmUsername = '123';
  // String confirmPW = '456';

  @override

  // void initState() {
  //   print('Login Page Initialized');
  //   super.initState();
  // }
  void dispose() {
    controllerUsername.dispose();
    controllerPW.dispose();
    super.dispose();
  }

    Future<void> loginUserWithEmailAndPassword() async {
    try {
      final userCredential =
          await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: controllerUsername.text.trim(),
        password: controllerPW.text.trim(),
      );
      print(userCredential);
      onLoginSuccess();
      
    } on FirebaseAuthException catch (e) {
      print(e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        //rtitle: Text('Login'),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: LayoutBuilder(
              builder: (context, BoxConstraints constraints) {
              return FractionallySizedBox(
              //widthFactor: constraints.maxWidth > 500 ? 0.5 : 1.0,
              widthFactor: screenWidth > 500 ? 0.5 : 1.0,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  //HeroWidget(title: widget.title,),
                  Lottie.asset(
                    'assets/lotties/Login.json',
                    height: 400.0,
                  ),
                  SizedBox(height: 20.0,),
                  TextField(
                  controller: controllerUsername,
                  decoration: InputDecoration(
                    labelText: 'Username',
                    hintText: 'Enter your username',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                  ),
                  onEditingComplete: () {
                    setState(() {});
                  },
                ),
                SizedBox(height: 10.0,),
                  TextField(
                  controller: controllerPW,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    hintText: 'Enter your password',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                  ),
                  onEditingComplete: () {
                    setState(() {});
                  },
                ),
                SizedBox(height: 20.0),
                  FilledButton(
                    onPressed: () async {
                      await loginUserWithEmailAndPassword();
                   }, 
                   style: FilledButton.styleFrom(
                    minimumSize: Size(double.infinity, 50.0),
                   ),
                  child: Text(widget.title),
                  ),
                  SizedBox(height: 50.0),
                ],
              ),
            );
              } 

            )
          ),
        ),
      )
    );
  }
  void onLoginSuccess() {
    
    //Navigator.pushReplacement(
      Navigator.pushAndRemoveUntil(
                  context, MaterialPageRoute(
                  builder: (context) {
                    return WidgetTree();
                  },
                )
                , (route) => false
                );
  }
}