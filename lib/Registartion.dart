import 'package:exam_student_info_app/LoginScreen.dart';
import 'package:exam_student_info_app/Student.dart';
import 'package:flutter/material.dart';

class Registration extends StatefulWidget {
  const Registration({super.key});

  @override
  State<Registration> createState() => _RegistrationState();
}

class _RegistrationState extends State<Registration> {
  TextEditingController name = TextEditingController();

  TextEditingController email = TextEditingController();
  TextEditingController mobile = TextEditingController();
  TextEditingController age = TextEditingController();
  TextEditingController address = TextEditingController();

  List<dynamic> course = [
    'BCA',
    'BCOM',
    'BBA',
    'BSC',
  ];

  String? selectedCourse;
  String gender = "Male";


  var _formkey = GlobalKey<FormState>();

  bool isTrue = true;

  void submitForm()
  {
    if(_formkey.currentState!.validate())
    {
      Student student = Student(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          name: name.text,
          age: age.text,
          email: email.text,
          phone: mobile.text,
          gender: gender, course: selectedCourse!,
          address: address.text);
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              behavior: SnackBarBehavior.floating,
              content: Text("Student Registration Successfully."))
      );

      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginScreen(student: student),));

    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo,
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 350,
            child: Form(
              key: _formkey,
          
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Registration Form",
                        style: TextStyle(
                          color: Colors.indigo,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10,),
                      Text(
                        "Sign Up",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
          
                      SizedBox(height: 20),
                      TextFormField(
                        controller: name,
                        decoration: InputDecoration(
                          label: Text("Name"),
                          prefixIcon: Icon(Icons.person),
                          hintText: "Enter the Name",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator:
                            (value) {
                          if(value == null || value.isEmpty)
                          {
                            return "Please enter the Password";
                          }
                        },
                      ),
          
                      SizedBox(height: 30),
                      TextFormField(
                        controller: email,
                        decoration: InputDecoration(
                          label: Text("Email"),
                          prefixIcon: Icon(Icons.email),
                          hintText: "Enter the Email",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (value) {
                          final emailRegx = RegExp(
                              r"[a-zA-Z0-9%.+-]+@[a-zA-Z]+\.[a-zA-Z]{2,}$");
          
                          if(value == null || value.isEmpty)
                          {
                            return "Please enter the Email";
                          }
          
                          if (!emailRegx.hasMatch(value.trim()))
                          {
                            return "Enter Valid Email";
                          }
          
                        },
                      ),
          
                      SizedBox(height: 20),
                      TextFormField(
                        controller: mobile,
                        maxLength: 10,
                        decoration: InputDecoration(
                          label: Text("Mobile"),
                          prefixIcon: Icon(Icons.phone),
                          hintText: "Enter the Mobile No",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator:
                            (value) {
                          if(value == null || value.isEmpty)
                          {
                            return "Please enter the Mobile No";
                          }
                        },
                      ),
          
                      SizedBox(height: 20),
                      TextFormField(
                        controller: age,
                        decoration: InputDecoration(
                          label: Text("Age"),
                          prefixIcon: Icon(Icons.lock),
                          hintText: "Enter the Age",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator:
                            (value) {
                          if(value == null || value.isEmpty)
                          {
                            return "Please enter the Age";
                          }
                        },
                      ),
          
                      SizedBox(height: 20),
                      Text("Gender", style: TextStyle(fontSize: 18),),
                      Row(
                        children: [
                          Text("Female"),
                          Radio(value: "Female",
                          groupValue: gender,
                            onChanged: (value) {
                              setState(() {
                                if(value != null)
                                 {
                                   gender = value;
                                 }
                              });
                            },
                          ),
                          Text("Male"),
                          Radio(value: "Male",
                            groupValue: gender,
                            onChanged: (value) {
                              setState(() {
                                if(value != null)
                                {
                                  gender = value;
                                }
                              });
                            },
                          ),
                        ],
                      ),
          
                      SizedBox(height: 20),
                      DropdownButtonFormField(
                        value: selectedCourse,
                        decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                        items:
                        course.map((course) {
                          return DropdownMenuItem(child: Text(course), value: course,);
                        },).toList(),
                        onChanged: (value) {
                        setState(() {
                          if(value != null)
                          {
                            selectedCourse = value as String;
                          }
                        });
                      },),
          
                      SizedBox(height: 20),
                      TextFormField(
                        controller: address,
                        maxLines: 3,
                        decoration: InputDecoration(
                          label: Text("Address"),
                          prefixIcon: Icon(Icons.location_on),
                          hintText: "Enter the Address",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator:
                            (value) {
                          if(value == null || value.isEmpty)
                          {
                            return "Please enter the Address";
                          }
                        },
                      ),
          
                      SizedBox(height: 10,),
          
                      SizedBox(width: double.infinity,
                        child: ElevatedButton.icon(
                          icon: Icon(Icons.app_registration),
                          onPressed: submitForm, label: Text('Register'),
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 20),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
