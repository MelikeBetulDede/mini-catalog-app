import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  final String name;
  final String surname;

  const DashboardScreen({super.key, required this.name, required this.surname});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool notification = false;
  bool darkMode = false;
  double volume = 40.0;
  String gender = "Kadın";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text("Dashboard"), backgroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Hoş Geldiniz",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(
              "${widget.name} ${widget.surname}",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Bildirimler"),
                Checkbox(value: notification, onChanged: (value){
                  setState(() {
                    notification = value!;
                  });
                }),
              ],
            ),
            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Karanlık Mod"),
                Switch(value: darkMode, onChanged: (value){
                  setState(() {
                    darkMode = value;
                  });
                })
              ],
            ),
            SizedBox(height: 20),

            Row(
              children: [
                Expanded(child: Text("Ses Seviyesi")),
                Expanded(
                  flex: 2,
                  child: Slider(
                    value: volume,
                    min: 0.0,
                    max: 100.0,
                    divisions: 10,
                    label: volume.round().toString(),
                    onChanged: (value){
                      setState(() {
                        volume = value;
                      });
                    }),
                )
              ],
            ),
            SizedBox(height: 20),
            
            Text("Cinsiyet"),

            RadioGroup<String>(
              groupValue: gender,
              onChanged: (value){
                setState(() {
                  gender = value!;
                });
              }, 
              child: Row(
              children: [
                Radio<String>(value: "Kadın"),
                Text("Kadın"),
                SizedBox(width: 20),
                Radio<String>(value: "Erkek"),
                Text("Erkek"),
                ],
              ),
            ),

            SizedBox(height: 30),

            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.blue.shade200,
                borderRadius: BorderRadius.circular(8),
              ),
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Seçmiş olduğunuz ayarlar:", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text("Bildirimler: ${notification ? "Açık" : "Kapalı"}"),
                  Text("Karanlık Mod: ${darkMode ? "Açık" : "Kapalı"}"),
                  Text("Ses Seviyesi: ${volume.round()}"),
                  Text("Cinsiyet: $gender"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}