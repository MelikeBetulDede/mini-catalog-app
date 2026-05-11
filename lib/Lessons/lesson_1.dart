import 'package:flutter/material.dart';

class Lesson1 extends StatelessWidget {
  const Lesson1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Row(
            children: [
              customContainer(),
              customContainer(),
              customContainer(),
              customContainer(),
            ],
          ),
        ),
      )
    );
  }

  Container customContainer() {
    return Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(16),
            //  border: Border.all(color: Colors.black, width: 2.0),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(0, 10),
              )
            ]
            ),
            margin: EdgeInsets.all(20.0),
            padding: EdgeInsets.all(1.0),
            child: Center(child: Text("Hello World!")),
          );
  }
}