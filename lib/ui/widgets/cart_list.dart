import 'package:shopping_app/ui/widgets/cart_counter.dart';
import 'package:shopping_app/ui/widgets/product_item.dart';
import 'package:flutter/material.dart';

import 'inherited/cart_controller.dart';

class CartList extends StatelessWidget {
  const CartList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount:CartController.of(context).products.length ,
        itemBuilder: (context,index)=>ProductItem(product: CartController.of(context).products[index]));
  }
}
