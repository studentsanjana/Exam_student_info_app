import 'package:exam_student_info_app/Student.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  final Student student;
  const ProfilePage({super.key,
  required this.student
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late Student student;

  @override
  void initState() {
    super.initState();
    student = widget.student;
  }

  Widget infoCard(IconData icon, String title, String value)
  {
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: Card(
          elevation: 3,
          child: ListTile(
            leading: CircleAvatar(
              child: Icon(icon),
            ),
            title: Text(title),
            subtitle: Text(value),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(backgroundColor: Colors.indigo,
         title: Text("Profile", style: TextStyle(
           color: Colors.white,
           fontSize: 25,
         ),
         ),
       centerTitle: true,
       ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                  color: Colors.indigo,
                  borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10),
              )),
        
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.person, size: 100, color: Colors.white,),
                  Text(widget.student.name, style: TextStyle(fontSize: 25, color: Colors.white),),
                ],
              ),
        
            ),
        
            infoCard(Icons.badge, "Student Id", student.id),
            infoCard(Icons.person, "Student Name", student.name),
            infoCard(Icons.email, "Student Email", student.email),
            infoCard(Icons.phone, "Student Phone", student.phone),
            infoCard(Icons.cake, "Student Age", student.age),
            infoCard(Icons.person, "Student Gender", student.gender),
            infoCard(Icons.book, "Student Course", student.course),
            infoCard(Icons.location_on, "Student Address", student.address),
          ],
        ),
      ),
    );
  }
}
