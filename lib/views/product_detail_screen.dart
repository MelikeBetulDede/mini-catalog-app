import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/product_model.dart';
import 'package:flutter_application_1/views/cart_screen.dart';
class ProductDetailScreen extends StatefulWidget {
  final Data product;
  final Set<int> cartIds;
   final List<Data> allProducts;

  const ProductDetailScreen({super.key, required this.product, required this.cartIds, required this.allProducts});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
  title: const Text("Back"),
  backgroundColor: Colors.white,

  actions: [
    IconButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CartScreen(
              products: widget.allProducts,
              cartIds: widget.cartIds,
            ),
          ),
        );
      },
      icon: const Icon(
        Icons.shopping_bag_outlined,
        color: Colors.black,
      ),
    ),
  ],
),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(widget.product.image ?? "",
            height: 350,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.product.name ?? "",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold
                ),
              ),
              SizedBox(height: 4),
              Text(widget.product.tagline ?? "",
                style: TextStyle(
                  fontStyle: FontStyle.italic,
                  color: Colors.grey.shade600
                ),
              ),
              SizedBox(height: 4),
              Text("Description",
                style: TextStyle(
                 fontSize: 20,
                 fontWeight: FontWeight.bold
                 ),
              ),
              Text(widget.product.description ?? "",
                style: TextStyle(
                  fontStyle: FontStyle.normal,
                  color: Colors.grey.shade800
                ),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: (){
                  setState(() {
                    widget.cartIds.add(widget.product.id ?? 0);
                  });

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Added to Cart"))
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  minimumSize: Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)
                  )
                ),
                child: Text("Buy Now for ${widget.product.price}", style: TextStyle(color: Colors.white),),
              ),
            ],
            ),
          ),
        ],
      ),
    );
  }
}