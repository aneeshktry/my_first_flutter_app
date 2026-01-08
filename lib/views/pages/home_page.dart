import 'package:flutter/material.dart';
import 'package:my_first_flutter_app/data/contants.dart';
import 'package:my_first_flutter_app/views/pages/add_new_task.dart';
import 'package:my_first_flutter_app/views/pages/course_page.dart';
import 'package:my_first_flutter_app/views/pages/task_list.dart';
//import 'package:my_first_flutter_app/views/pages/onboarding_page.dart';
//import 'package:my_first_flutter_app/data/contants.dart';
import 'package:my_first_flutter_app/views/widgets/container_widget.dart';
import 'package:my_first_flutter_app/views/widgets/hero_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> list = [
KValue.basicLayout, KValue.keyConcepts, KValue.cleanUI, KValue.fixBugs
    ];
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.0),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 10.0,),
            HeroWidget(
              title: 'Flutter App',
              nextPage: CoursePage(),
            ),
            SizedBox(height: 5.0,),
            Column(
              children: 
                List.generate(list.length, (index) => ContainerWidget(
                  title: list[index], 
                  //title: list.elementAt(index),
                  description: 'This is the main area of the app where you can find various features and functionalities.'
                )),
            ),
            // ...List.generate(4, (index) => ContainerWidget(
            //       title: 'Welcome to the Home Page!', 
            //       description: 'This is the main area of the app where you can find various features and functionalities.'
            //     )),

            
            // ContainerWidget(
            //   title: 'Welcome to the Home Page!', 
            //   description: 'This is the main area of the app where you can find various features and functionalities.'
            // ),
            // ContainerWidget(
            //   title: 'Welcome to the Home Page!', 
            //   description: 'This is the main area of the app where you can find various features and functionalities.'
            // ),
            // ContainerWidget(
            //   title: 'Welcome to the Home Page!', 
            //   description: 'This is the main area of the app where you can find various features and functionalities.'
            // ),
            // ContainerWidget(
            //   title: 'Welcome to the Home Page!', 
            //   description: 'This is the main area of the app where you can find various features and functionalities.'
            // ),
            ElevatedButton(
            onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return AddNewTask();
            } ),);
            }, 
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal,
              foregroundColor: Colors.white,
            ),
            child: Text("Add New Task"),
            ),
            ElevatedButton(
            onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) {
              return TaskList();
            } ),);
            }, 
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal,
              foregroundColor: Colors.white,
            ),
            child: Text("Task List"),
            ),
          ],
        ),
      ),
    );
  }
}