import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class registerpage extends StatefulWidget {
  const registerpage({super.key});

  @override
  State<registerpage> createState() => _registerpageState();
}

class _registerpageState extends State<registerpage> {
  final _formkey = GlobalKey<FormState>();
  final usercrntl = TextEditingController();
  final emailcntrl = TextEditingController();
  final passcntrl = TextEditingController();

  bool isloading = false;

  Future<void> register() async {
    if (!_formkey.currentState!.validate()) {
      return;
    }

    setState(() {
      isloading = true;
    });

    try {
      var url = Uri.parse("http://192.168.1.54/flutter_auth/register.php");

      var response = await http.post(
        url,
        body: {
          "name": usercrntl.text.trim(),
          "email": emailcntrl.text.trim(),
          "password": passcntrl.text.trim(),
        },
      );

      var data = jsonDecode(response.body);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(data['status'])));

      if (data['success'] == true) {
        Navigator.pop(context);
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    } finally {
      setState(() {
        isloading = false;
      });
    }
  }

  @override
  void dispose() {
    usercrntl.dispose();
    emailcntrl.dispose();
    passcntrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Registerpage")),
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
                  controller: usercrntl,
                  decoration: InputDecoration(
                    labelText: "Enter Username",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Username is required ";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: emailcntrl,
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
                  controller: passcntrl,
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
                ElevatedButton(onPressed: register, child: Text("Register")),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
