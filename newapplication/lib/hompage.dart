import 'package:flutter/material.dart';

class homescn extends StatefulWidget {
  const homescn({super.key});

  @override
  State<homescn> createState() => _homescnState();
}

class _homescnState extends State<homescn> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("home")),
      body: Center(child: Text("welcomehome")),
    );
  }
}
