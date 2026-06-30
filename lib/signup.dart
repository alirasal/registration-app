import 'package:flutter/material.dart';
import 'package:loginpage/login.dart';

class Signup extends StatefulWidget {
  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  TextEditingController Usernamec = TextEditingController();

  TextEditingController emaila = TextEditingController();

  TextEditingController pass1 = TextEditingController();

  TextEditingController pass2 = TextEditingController();
  bool visible = true;
  bool visible1 = true;
  final formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Form(
        key: formkey,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(left: 30, right: 30),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 10),
                  Text(
                    "Sign up",
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 15),
                  Text("create an account,It's free"),
                  SizedBox(height: 10),
                  Align(alignment: Alignment.topLeft, child: Text("Username")),
                  TextField(
                    controller: Usernamec,
                    decoration: InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      border: OutlineInputBorder(),
                      fillColor: const Color.fromARGB(255, 255, 255, 255),
                      filled: true,
                    ),
                  ),
                  SizedBox(height: 10),
                  Align(alignment: Alignment.topLeft, child: Text("Email")),
                  SizedBox(height: 10),
                  TextFormField(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Email is Required";
                      }
                      if (!(value.contains("@") && value.contains("."))) {
                        return "Enter a valid email";
                      }
                      return null;
                    },
                    controller: emaila,
                    decoration: InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      border: OutlineInputBorder(),
                      fillColor: Colors.white,
                      filled: true,
                    ),
                  ),
                  SizedBox(height: 10),
                  Align(alignment: Alignment.topLeft, child: Text("Password")),
                  SizedBox(height: 10),
                  TextFormField(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "password is Required";
                      }
                      if (value.length != 8) {
                        return "password must be 8 charecter";
                      }
                    },
              
                    obscureText: visible,
                    controller: pass1,
                    decoration: InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            visible = !visible;
                          });
                        },
                        icon: visible
                            ? Icon(Icons.visibility_off)
                            : Icon(Icons.visibility),
                      ),
                      border: OutlineInputBorder(),
                      fillColor: Colors.white,
                      filled: true,
                    ),
                  ),
                  SizedBox(height: 10),
                  Align(
                    alignment: Alignment.topLeft,
                    child: Text("Confirm Password"),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "password is Required";
                      }
                      if (value.length != 8) {
                        return "password must be 8 charecter";
                      }
                      if (value != pass2.text) {
                        return "Password is not matched";
                      }
                    },
                    obscureText: visible1,
                    controller: pass2,
                    decoration: InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                      ),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            visible1 = !visible;
                          });
                        },
                        icon: visible1
                            ? Icon(Icons.visibility_off)
                            : Icon(Icons.visibility),
                      ),
                      border: OutlineInputBorder(),
                      fillColor: Colors.white,
                      filled: true,
                    ),
                  ),
                  SizedBox(height: 30),
                  SizedBox(
                    height: 65,
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
              
                        side: BorderSide(width: 1.5),
                      ),
              
                      onPressed: () {
                        if (formkey.currentState!.validate()) {
                          print("save");
                        }
                      },
                      child: Text(
                        "Sign up",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have an account?",
                        style: TextStyle(fontSize: 15),
                      ),
                      SizedBox(height: 180),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Login()),
                          );
                        },
                        child: Text(
                          "Login",
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
