import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loginpage/forget.dart';
import 'package:loginpage/signup.dart';

class Login extends StatefulWidget {
  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController loginstr = TextEditingController();
  TextEditingController pass = TextEditingController();
  bool visible = true;
  final formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Form(
        key: formkey,
        child: Padding(
          padding: const EdgeInsets.only(left: 30, right: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Text("Login", style: GoogleFonts.poppins(fontSize: 25)),
              ),
              Text("Login to your account"),
              SizedBox(height: 10),
              Align(alignment: Alignment.topLeft, child: Text("Email")),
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
                controller: loginstr,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  fillColor: const Color.fromARGB(255, 255, 255, 255),
                  filled: true,
                ),
              ),
              SizedBox(height: 10),
              Align(
                alignment: Alignment.topLeft,
                child: Text("Password"),
              ), //first text then wrapwith widgets and change to alignment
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
                controller: pass,
                decoration: InputDecoration(
                  fillColor: const Color.fromARGB(255, 255, 255, 255),
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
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
                ),
              ),
              SizedBox(height: 10),
              // Align(
              //   alignment: Alignment.topRight,
              //   child: TextButton(
              //     onPressed: () {},
              //     child: Text("Forgot password?"),
              //   ),
              // ),
              // Align(
              //   alignment: Alignment.topRight,
              //   child: Text("Forgot password?"),
              // ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Forget()),
                  );
                },
                child: Align(
                  alignment: Alignment.topRight,
                  child: Text(
                    "Forgot password?",
                    style: GoogleFonts.aBeeZee(
                      fontSize: 15,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 40),
              SizedBox(
                height: 65,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (formkey.currentState!.validate()) {
                      print("save");
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    side: BorderSide(color: Colors.black, width: 1.5),
                  ),
                  child: Text(
                    "Login",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have a account?", style: TextStyle(fontSize: 15)),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Signup()),
                      );
                    },
                    child: Text(
                      "  Sign up",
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
    );
  }
}
