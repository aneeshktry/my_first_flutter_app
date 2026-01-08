import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:my_first_flutter_app/data/classes/activity_class.dart';
import 'package:my_first_flutter_app/views/widgets/hero_widget.dart';

class CoursePage extends StatefulWidget {
  const CoursePage({super.key});

  @override
  State<CoursePage> createState() => _CoursePageState();
}

class _CoursePageState extends State<CoursePage> {
  bool isFirst = true;
  
  @override
  void initState() {
    getData();
    super.initState();
  }

  Future getData() async {
    var url =
      Uri.https('bored-api.appbrewery.com', '/random');

  // Await the http get response, then decode the json-formatted response.
  var response = await http.get(url);
  if (response.statusCode == 200) {
    return Activity.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  } else {
    throw Exception('Failed to load album');
  }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Course Page'),
        actions: [
          IconButton(
            icon: Icon(Icons.switch_access_shortcut),
            onPressed: () {
              setState(() {
                isFirst = !isFirst;
              });
            },
          ),
        ],
      ),
      body: FutureBuilder(future: getData(), builder: (context, AsyncSnapshot snapshot) {
    Widget widget;
        if (snapshot.connectionState == ConnectionState.waiting) {
    //return Center(child: CircularProgressIndicator());
     widget = Center(child: CircularProgressIndicator());
    }
    if (snapshot.hasData) {
      Activity activity = snapshot.data;
        //return Padding(
          widget = Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.0),
      child: SingleChildScrollView(
        child: AnimatedCrossFade(firstChild: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            HeroWidget(
              title: activity.activity,
            ),
            Text('Type: ${activity.type}'),
          ],
        ), secondChild: Center(child: Image.asset('assets/images/images.jpeg'),), 
        crossFadeState: isFirst ? CrossFadeState.showFirst : CrossFadeState.showSecond, 
        duration: Duration(microseconds: 1000)),
      ),
    );
      }else{
        //return Center(child: Text('No data found'));
        widget = Center(child: Text('No data found'));
      }
      return widget;
      }
      ),
    );
  }
}