import 'package:e_commerce_app/components/cart_item.dart';
import 'package:e_commerce_app/models/cart.dart';
import 'package:e_commerce_app/models/shoe.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Consumer<Cart>(builder: (context, value, child) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Heading
          const Text(
            "My Cart",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24,),
            ),
      
            const SizedBox(height: 10,),
      
            Expanded(child: ListView.builder(
              itemCount: value.getUsercart().length,
              itemBuilder: (context, index){
              // Get individual shoe
              Shoe individualShoe = value.getUsercart()[index];
      
              // Return the cart item
              return CartItem(shoe: individualShoe,);
            },),)
        ],
      ),
    )
    );
  }
}