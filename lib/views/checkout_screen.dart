import 'package:flutter/material.dart';
import 'package:flutter_application_1/views/home_screen.dart';

class CheckoutScreen extends StatelessWidget {
  final Set<int> cartIds;

  final TextEditingController cardNameController =
      TextEditingController();

  final TextEditingController cardNumberController =
      TextEditingController();

  final TextEditingController expiryController =
      TextEditingController();

  final TextEditingController cvvController =
      TextEditingController();

  CheckoutScreen({super.key, required this.cartIds});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Checkout"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Text(
              "Card Information",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            TextField(
              controller: cardNameController,
              decoration: InputDecoration(
                hintText: "Card Holder Name",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 12),

            TextField(
              controller: cardNumberController,
              decoration: InputDecoration(
                hintText: "Card Number",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 12),

            TextField(
              controller: expiryController,
              decoration: InputDecoration(
                hintText: "MM/YY",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 12),

            TextField(
              controller: cvvController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "CVV",
                border: OutlineInputBorder(),
              ),
            ),

            Spacer(),

            ElevatedButton(onPressed: () {
            String cardName = cardNameController.text;
            String cardNumber = cardNumberController.text;
            String expiry = expiryController.text;
            String cvv = cvvController.text;

            if (cardName.isEmpty ||
              cardNumber.isEmpty ||
              expiry.isEmpty ||
              cvv.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Please fill in all fields")),
            );
            } 
            else if (cardNumber.length != 16) {
              ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Card number must be 16 digits")),
            );
            } 
            else if (cvv.length != 3) {
              ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("CVV must be 3 digits")),
            );
            } 
            else if (!expiry.contains("/")) {
              ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Expiry date must be like MM/YY")),
            );
            } 
            else {
            cartIds.clear();

            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
              builder: (context) => HomeScreen(),
            ),
              (route) => false,
          );

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Payment completed successfully")),
            );
          }
        },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              minimumSize: Size.fromHeight(50),
            ),
            child: Text("Complete Payment", style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}