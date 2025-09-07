import 'package:shopping_app/ui/screens/cart_screen.dart';
import 'package:flutter/material.dart';

import 'inherited/cart_controller.dart';

class CartCounter extends StatelessWidget {
  const CartCounter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(right: 16, left: 16, top: 10, bottom: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.purple.withOpacity(0.3),
      ),
      child: Row(
        children: [
          Text(
            "${CartController.of(context).products.length}",
            style: TextStyle(
              fontSize: 22,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(width: 16),
          IconButton(icon:Icon(Icons.shopping_cart), color: Colors.white,
            onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>ShoppingCartScreen()));
            }
            ,),
        ],
      ),
    );
  }
}
