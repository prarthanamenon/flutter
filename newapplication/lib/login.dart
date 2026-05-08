import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:newapplication/hompage.dart';
import 'package:newapplication/register.dart';

class loginpage extends StatefulWidget {
  loginpage({super.key});

  @override
  State<loginpage> createState() => _loginpageState();
}

class _loginpageState extends State<loginpage> {
  final _formkey = GlobalKey<FormState>();

  final emailcontrl = TextEditingController();
  final passcntrl = TextEditingController();

  bool isloading = false;

  Future<void> loginUser() async {
    var url = Uri.parse("http://192.168.1.54/flutter_auth/login.php");

    try {
      var response = await http.post(
        url,
        headers: {"Accept": "application/json"},
        body: {"email": emailcontrl.text, "password": passcntrl.text},
      );

      print(response.body);

      var data = jsonDecode(response.body);

      if (data["success"] == true) {
        print("Login Success");
      } else {
        print(data["status"]);
      }
    } catch (e) {
      print(e.toString());
    }
  }

  @override
  void dispose() {
    emailcontrl.dispose();
    passcntrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightGreen[100],
      appBar: AppBar(
        backgroundColor: Colors.lightGreen,
        centerTitle: true,
        title: Text("Login"),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Form(
            key: _formkey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Enter your details",
                  style: TextStyle(fontSize: 25, color: Colors.black),
                ),
                SizedBox(height: 80),
                TextFormField(
                  decoration: InputDecoration(
                    labelText: "Enter Email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Email is required ";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                TextFormField(
                  controller: emailcontrl,
                  decoration: InputDecoration(
                    labelText: "Enter Password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Password is required ";
                    }
                    return null;
                  },
                ),

                SizedBox(height: 20),
                ElevatedButton(onPressed: loginUser, child: Text("Login")),
                SizedBox(height: 20),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => registerpage()),
                    );
                  },
                  child: Text("create  an Account"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
