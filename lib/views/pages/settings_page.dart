import 'package:flutter/material.dart';
import 'package:my_first_flutter_app/views/pages/expanded_flexible_page.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({
    super.key,
    required this.title,
    });
  final String title;
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  TextEditingController controller = TextEditingController();
  bool? isChecked = false;
  bool isSwitched = false;
  double sliderValue = 0.0;
  String? dropdownValue = 'o1';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
appBar: AppBar(
        //title: Text('Settings Page'),
        title: Text(widget.title),
        leading: BackButton(
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        //automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          DropdownButton(
            value: dropdownValue,
            items: [
              DropdownMenuItem(
                value: 'o1',
                child: Text('Option 1'),
              ),
              DropdownMenuItem(
                value: 'o2',
                child: Text('Option 2'),
              ),
              DropdownMenuItem(
                value: 'o3',
                child: Text('Option 3'),
              ),
            ], 
            onChanged: (String? value) {
              setState(() {
                dropdownValue = value;
              });
            print(value);
          },
          ),
          TextField(
            controller: controller,
            decoration: InputDecoration(
              labelText: 'Name',
              border: OutlineInputBorder(),
            ),
            onEditingComplete: () {
              setState(() {});
            },
          ),
          FittedBox(child: Text(controller.text)),
          Checkbox(
            tristate: true,
            value: isChecked, 
            onChanged: (bool? value) {
              setState(() {
                isChecked = value;
              });
            },
          ),
            CheckboxListTile(
              tristate: true,
              title: Text('Receive Notifications'),
              value: isChecked, 
              onChanged: (bool? value) {
              setState(() {
                isChecked = value;
              });
            },
          ),
          Switch(
            value: isSwitched, 
            onChanged: (bool value) {
              setState(() {
                isSwitched = value;
              });
            },
          ),
          SwitchListTile.adaptive(
            title: Text('Enable Dark Mode'),
            value: isSwitched, 
            onChanged: (bool value) {
              setState(() {
                isSwitched = value;
              });
            },
          ),
          Slider(
            max: 10.0,
            value: sliderValue,
            divisions: 10, 
            onChanged: (double value) {
              setState(() {
                sliderValue = value;
              });
              print(value);
            },
          ),
          GestureDetector(
            child: Image.asset('assets/images/images.jpeg'),
            onTap: () {
              print('Image Tapped');
            },
          ),
          InkWell(
            child: Container(
              height: 50,
              width: double.infinity,
              color: Colors.black12,
            ),
            onTap: () {
              print('Image1 Tapped');
            },
          ),
          ElevatedButton(
            onPressed: () {
            print('Elevated Button Pressed');
            }, 
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal,
              foregroundColor: Colors.white,
            ),
            child: Text("Submit"),
            ),
            ElevatedButton(
            onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('This is a Snackbar'),
                duration: Duration(seconds: 2),
                behavior: SnackBarBehavior.floating,
              ),
            );
            }, 
            child: Text("Open Snackbar"),
            ),
            Divider(
              color: Colors.teal,
              thickness: 2.0,
              endIndent: 50.0,
            ),
            // Container(
            //   height: 50.0,
            //   child: VerticalDivider(),
            // ),
            ElevatedButton(
            onPressed: () {
            showDialog(context: context, builder: (context) {
              //return AboutDialog();
              return AlertDialog(
                title: Text('Dialog Title'),
                content: Text('This is the content of the dialog.'),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    }, 
                    child: Text('Close'),
                  ),
                ],
              );
            },);
            }, 
            child: Text("Open Dialog"),
            ),
            FilledButton(
            onPressed: () {
            print('Filled Button Pressed');
            }, 
            child: Text("Submit"),
            ),
            TextButton(
            onPressed: () {
            print('Text Button Pressed');
            }, 
            child: Text("Submit"),
            ),
            OutlinedButton(
            onPressed: () {
              Navigator.push(context, 
              MaterialPageRoute(builder: (context) {
                   return ExpandedFlexiblePage();
              }
              ), 
              );
            }, 
            child: Text("Show Flexible and Expanded"),
            ),
            CloseButton(),
          BackButton(),
          ],
        ),
      ),
    ),
    );
  }
}