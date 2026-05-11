import 'package:flutter/material.dart';

class HomeScreen_lesson extends StatefulWidget {
  const HomeScreen_lesson({super.key});

  @override
  State<HomeScreen_lesson> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen_lesson> {
  String displayText = "Herhangi bir metin yazılmadı.";
  TextEditingController textController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(displayText),

              SizedBox(height: 30),

              TextField(
                controller: textController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Metin girişi gerçekleştiriniz."
                ),
              ),
              SizedBox(height: 30),

              ElevatedButton(onPressed: (){
                setState(() {
                  displayText = textController.text;
                });
              }, 
              child: Text("Yazdır")
              ),
            ],
          ),
        ),
      ),
    );
  }
}