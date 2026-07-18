import 'package:exam_student_info_app/HomeScreen.dart';
import 'package:exam_student_info_app/Student.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  final Student student;

  const LoginScreen({super.key,
    required this.student
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late Student student;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    student = widget.student;
  }
  TextEditingController email = TextEditingController();

  TextEditingController password = TextEditingController();

  var _formkey = GlobalKey<FormState>();

  bool isTrue = true;

  void submitForm()
  {
    if(_formkey.currentState!.validate())
     {
       ScaffoldMessenger.of(context).showSnackBar(
         SnackBar(
             behavior: SnackBarBehavior.floating,
             content: Text("Student Login Successfully."))
       );

       Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomeScreen(student: student),));

     }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo,
      body: Center(
        child: Container(
          width: 350,
          child: Form(
            key: _formkey,

            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Login Page",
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

                           if(value != widget.student.email)
                           {
                             return "Please entre the Correct Email";
                           }

                      },
                    ),

                    SizedBox(height: 20),
                    TextFormField(
                      controller: password,
                      obscureText: isTrue,
                      decoration: InputDecoration(
                        label: Text("Password"),
                        prefixIcon: Icon(Icons.lock),
                        suffixIcon: IconButton(onPressed: (){
                          setState(() {
                            isTrue = !isTrue;
                          });
                        }, icon: isTrue ? Icon(Icons.visibility_off)
                        : Icon(Icons.visibility)
                        ),
                        hintText: "Enter the Password",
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
                        if(value.length < 6)
                        {
                          return "Please enter Maximum 6 character password";
                        }
                      },
                    ),

                    SizedBox(height: 10,),

                    SizedBox(width: double.infinity,
                    child: ElevatedButton.icon(
                        icon: Icon(Icons.login),
                        onPressed: submitForm, label: Text('Login'),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 15),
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
    );
  }
}
