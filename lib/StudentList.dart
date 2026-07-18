import 'package:exam_student_info_app/StudentDetail.dart';
import 'package:flutter/material.dart';

class StudentList extends StatefulWidget {
  const StudentList({super.key});

  @override
  State<StudentList> createState() => _StudentListState();
}

class _StudentListState extends State<StudentList> {
  List<Map<String, dynamic>> student = [
    {
      'name' : 'Sanjana Patel',
      'id' : 101,
      'course' : 'BCA',
    },
    {
      'name' : 'Kashish Solanki',
      'id' : 102,
      'course' : 'BCOM',
    },
    {
      'name' : 'Riddhi Rajput',
      'id' : 103,
      'course' : 'BBA',
    },
    {
      'name' : 'Narmada Kumavat',
      'id' : 104,
      'course' : 'BSC',
    }
  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Student List",
      style: TextStyle(fontSize: 25,),
      ),
      backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(itemBuilder: (context, index) {
        return Card(
          elevation: 3,
          child: ListTile(
            leading: CircleAvatar(child: Icon(Icons.person, size: 25,)),
            title: Text(student[index]['name']),
            subtitle: Text(student[index]['course']),
            trailing: TextButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) {
                return StudentDetail(id: student[index]['id'],);
              },));
            }, child: Text("Student Detail"))
          ),
        );
      }, itemCount: student.length,),
    );
  }
}
