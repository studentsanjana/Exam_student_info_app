import 'package:flutter/material.dart';

class StudentDetail extends StatefulWidget {
  final int id;
  const StudentDetail({super.key,
  required this.id,
  });

  @override
  State<StudentDetail> createState() => _StudentDetailState();
}

class _StudentDetailState extends State<StudentDetail> {
  late int index;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    index = widget.id;
  }

  List<Map<String, dynamic>> student = [
     {
      'name': 'Sanjana Patel',
      'id': 101,
      'course': 'BCA',
      'age': 20,
      'mobile': '8595635965',
      'gender': 'Male',
      'address': 'Vatstral Ahmedabad',
    },
   {
      'name': 'Kashish Solanki',
      'id': 102,
      'course': 'BCOM',
      'age': 20,
      'mobile': '8595635965',
      'gender': 'Male',
      'address': 'Vatstral Ahmedabad',
    },
    {
      'name': 'Riddhi Rajput',
      'id': 103,
      'course': 'BBA',
      'age': 20,
      'mobile': '8595635965',
      'gender': 'Male',
      'address': 'Vatstral Ahmedabad',
    },
    {
      'name': 'Narmada Kumavat',
      'id': 104,
      'course': 'BSC',
      'age': 20,
      'mobile': '8595635965',
      'gender': 'Male',
      'address': 'Vatstral Ahmedabad',
    }
  ];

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
        title: Text("Student Details", style: TextStyle(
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


            ),

            for(int i = 0; i < student.length; i++)
                  if(index == student[i]['id'])
                    infoCard(Icons.badge, "Student Id", student[i]['name']),
                    // infoCard(Icons.person, "Student email", student[i]['email']),
                    // infoCard(Icons.badge, "Student Name", student[i]['name']),
            // infoCard(Icons.person, "Student Name", student.),
            // infoCard(Icons.email, "Student Email", student.email),
            // infoCard(Icons.phone, "Student Phone", student.phone),
            // infoCard(Icons.cake, "Student Age", student.age),
            // infoCard(Icons.person, "Student Gender", student.gender),
            // infoCard(Icons.book, "Student Course", student.course),
            // infoCard(Icons.location_on, "Student Address", student.address),
          ],
        ),
      ),
    );
  }
}
