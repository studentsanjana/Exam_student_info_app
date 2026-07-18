import 'package:exam_student_info_app/ProfilePage.dart';
import 'package:exam_student_info_app/Setting.dart';
import 'package:exam_student_info_app/Student.dart';
import 'package:exam_student_info_app/StudentList.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  final Student student;

  const HomeScreen({super.key,
    required this.student
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Student student;
  int _cureentIndex = 0;

  late List<dynamic> pages = [
    DashboardPage(),
    StudentList(),
    ProfilePage(student: widget.student,),
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    student = widget.student;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text("Dashbaord", style: TextStyle(
          color: Colors.white,
          fontSize: 25,
        ),
        ),
      ),
      body: pages[_cureentIndex],
      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.indigo),
                accountName: Text(student.name),
                accountEmail: Text(student.email,),
                currentAccountPicture: CircleAvatar(
                  child: Icon(Icons.person, color: Colors.white,),
                ),
            ),
            ListTile(title: Text("Home"),
              leading: Icon(Icons.home),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(title: Text("Setting"),
              leading: Icon(Icons.settings),
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return Setting();
                },));
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _cureentIndex,
        items: [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Student List'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
      ],
      onTap: (value) {
        setState(() {
          _cureentIndex = value;
        });
      },
      ),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> list = [
      {
        'title' : 'Student',
        'icon' : Icons.person,
        'color' : Colors.blue,
      },
      {
        'title' : 'Add Student',
        'icon' : Icons.person_add,
        'color' : Colors.green,
      },
      {
        'title' : 'Setting',
        'icon' : Icons.settings,
        'color' : Colors.purple,
      },
      {
        'title' : 'About',
        'icon' : Icons.info,
        'color' : Colors.blueAccent,
      },
    ];
    return GridView.builder(
      itemCount: list.length,
      gridDelegate:
    SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        crossAxisCount: 2),
        itemBuilder: (context, index) {
          return Card(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(list[index]['icon'], size: 40, color: list[index]['color'],),
                Text("${list[index]['title']}", style: TextStyle(fontSize: 25,
                  color: list[index]['color'],),
                ),
              ],
            ),
          );
        },
    );
  }
}

