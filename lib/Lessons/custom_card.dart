import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/product_model.dart';


class CustomCard extends StatefulWidget {
  final Data product;
  final Set<int> cardIds;
  const CustomCard({super.key, required this.product, required this.cardIds});

  @override
  State<CustomCard> createState() => _CustomCardState();
}

class _CustomCardState extends State<CustomCard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}