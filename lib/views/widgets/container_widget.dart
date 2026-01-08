import 'package:flutter/material.dart';
import 'package:my_first_flutter_app/data/contants.dart';

class ContainerWidget extends StatelessWidget {
  const ContainerWidget(
    {
      super.key,
      required this.title,
      required this.description,
    }
  );

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 0.0),
            child: Card(
             // margin: EdgeInsets.zero,
              child: Padding(
                padding: EdgeInsets.only(top: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: KTextStyle.titleStyle,
                      // TextStyle(
                      //   fontSize: 20.0,
                      //   color: Colors.teal,
                      //   fontWeight: FontWeight.bold,
                      //   ),
                    ),
                    Text(
                      description,
                      style: KTextStyle.descriptionText,
                    ),
                  ],
                ),
              ),
            ),
            );
  }
}