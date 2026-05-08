import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class profilepage extends StatefulWidget {
  const profilepage({super.key});

  @override
  State<profilepage> createState() => _profilepageState();
}

class _profilepageState extends State<profilepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 50),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: NetworkImage(
                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR-NnxVuGFwCd3FIThQQmrNIkodawZ89JJ_p7SSBqHvVA&s",
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: Colors.blueGrey,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text("pro"),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Neelesh Chaudhary",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text("UI / UX Designer"),
                  SizedBox(height: 10),
                  Text(
                    "Loream ipsum dolor slt amet,consectetur adipiscing elit ornare pretium placerat ut platea",
                  ),
                  SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Icon(Icons.language),
                      Icon(Icons.camera_alt),
                      Icon(Icons.alternate_email),
                      Icon(Icons.work),
                      Icon(Icons.facebook),
                      Icon(Icons.brush),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 15),
                            side: BorderSide(color: Colors.blue),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: Text("message"),
                        ),
                      ),
                      SizedBox(width: 20),
                      SizedBox(height: 10),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 15),
                            side: BorderSide(color: Colors.blue),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: Text("connect"),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(children: [Text("23"), Text("post")]),
                      Column(children: [Text("326"), Text("followers")]),
                      Column(children: [Text("120"), Text("following")]),
                    ],
                  ),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundImage: NetworkImage(
                          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR-NnxVuGFwCd3FIThQQmrNIkodawZ89JJ_p7SSBqHvVA&s",
                        ),
                      ),
                      SizedBox(width: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("neelesh chaudhary"),
                          Text("UI/ UX Designer"),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 10),

                  Align(
                    alignment: AlignmentGeometry.centerLeft,
                    child: Text(
                      style: TextStyle(fontWeight: FontWeight.bold),
                      "About",
                    ),
                  ),
                  SizedBox(height: 10),
                  Align(
                    alignment: AlignmentGeometry.centerLeft,
                    child: Text(
                      "His professional reputation is built on high-impact roles at top-tier companies like Zomato and Nykaa. Feedback from his colleagues and the design community consistently highlights:",
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
