import 'package:exam_student_info_app/LoginScreen.dart';
import 'package:exam_student_info_app/Registartion.dart';
import 'package:flutter/material.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {

  bool isTrue = false;

  bool isDark = true;

  bool isSound = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text(
          "Setting",
          style: TextStyle(color: Colors.white, fontSize: 25),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Card(
              child: SwitchListTile(
                title: Text("Dark Mode", style: TextStyle(fontSize: 20),),
                subtitle: Text("Enable or disable dark mode"),
                secondary: Icon(Icons.dark_mode),
                value: isTrue,
              onChanged: (value) {
                return setState(() {
                  isTrue = value;
                });
              },
              ),
            ),

            SizedBox(height: 10,),
            Card(
              child: SwitchListTile(
                title: Text("Notification", style: TextStyle(fontSize: 20),),
                subtitle: Text("On the notification"),
                secondary: Icon(Icons.dark_mode),
                value: isDark,
                onChanged: (value) {
                  return setState(() {
                    isDark = value;
                  });
                },
              ),
            ),


            SizedBox(height: 10,),
            Card(
              child: SwitchListTile(
                title: Text("Sound", style: TextStyle(fontSize: 20),),
                subtitle: Text("Enable Sound"),
                secondary: CircleAvatar(
                    child: Icon(Icons.play_arrow)),
                value: isSound,
                onChanged: (value) {
                  return setState(() {
                    isSound = value;
                  });
                },
              ),
            ),

            SizedBox(height: 10,),
            SizedBox(width: double.infinity,
            child: ElevatedButton.icon(onPressed: (){
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
                return Registration();
              },));
            }, label: Text('Registration'),
            icon: Icon(Icons.logout),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo, foregroundColor: Colors.white),
            ),
            ),
          ],
        ),
      ),
    );
  }
}
