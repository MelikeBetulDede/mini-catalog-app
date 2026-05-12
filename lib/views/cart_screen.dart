import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/product_model.dart';
import 'package:flutter_application_1/views/checkout_screen.dart';
class CartScreen extends StatefulWidget {
  final List<Data> products;
  final Set<int> cartIds;

  const CartScreen({super.key, required this.products, required this.cartIds});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    final cartProducts = widget.products
    .where((element)=> widget.cartIds.contains(element.id))
    .toList();
    
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Cart"),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Expanded(
                child: cartProducts.isEmpty ? 
          
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.shopping_cart_outlined, 
                        size: 64, 
                        color: Colors.grey,
                      ),
                    SizedBox(height: 16),
                    Text(
                      "Your cart is empty",
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "Add items to start shopping",
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                    ],
                  ),
                )
          
              : ListView.builder(
                itemCount: cartProducts.length, 
                itemBuilder: (context,index){
                  final data = cartProducts[index];
                  return Container(
              width: double.infinity,
              margin: EdgeInsets.all(4),
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0, 6),
                  ),
                ]
              ),
              
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      data.image ?? "",
                      width: 60.0,
                      height: 60.0,
                      ),
                  ),
          
                    SizedBox(width: 16.0),
                    
                    Expanded(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                        Text(
                         data.name ?? "" , 
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      
                        Text(
                          data.tagline ?? "" , 
                          style: TextStyle(fontSize: 14,),
                        ),
                      
                        Text(
                          data.price ?? "" , 
                          style: TextStyle(fontSize: 14,),
                        ),
                      ],
                                    ),
                    ),
          
                  SizedBox(width: 16),
          
                  IconButton(onPressed: (){
                    setState(() {
                      widget.cartIds.remove(data.id ?? 0);
                    });
                  }, icon: Icon(Icons.remove_circle_outline)),
                ],
              ),
            );
                  },
                ),
              ),
              SizedBox(height: 6),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: EdgeInsets.all(12),
                child: Text(
                  "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Vestibulum malesuada mi feugiat neque tempus efficitur. Sed bibendum eros tortor, sit amet consequat dolor interdum in.",
                  style: TextStyle(color: Colors.grey.shade700),
                  ),
              ),
              SizedBox(height: 12),
              ElevatedButton(
                onPressed: (){
                  Navigator.push(
                    context, 
                    MaterialPageRoute(
                      builder: (context)=>CheckoutScreen(
                      cartIds: widget.cartIds
                      ),
                    ),
                  );
                }, 
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  minimumSize: Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(12),
                  )
                ),
                child: Text("Checkout", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}