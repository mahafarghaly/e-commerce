import 'package:flutter/material.dart';

import '../widgets/cart_list.dart';

class ShoppingCartScreen extends StatelessWidget {
  const ShoppingCartScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Shopping Cart"),
      ),
      body: Padding(padding: EdgeInsets.all(16),
      child: CartList(),),
    );
  }
}
