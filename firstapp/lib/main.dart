import 'package:firstapp/UI.dart';
import 'package:firstapp/gallery.dart';
import 'package:firstapp/home.dart';
import 'package:firstapp/image.dart';
import 'package:firstapp/profile.dart';
import 'package:firstapp/register.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(myapp());
}

class myapp extends StatelessWidget {
  const myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: imagegallery());
  }
}
