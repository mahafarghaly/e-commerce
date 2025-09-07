import 'package:flutter/material.dart';

import '../../../model/product.dart';
import 'cart_inherited_widget.dart';

class CartController extends StatefulWidget {
  final Widget child;
  const CartController({super.key, required this.child});

  @override
  State<CartController> createState() => CartControllerState();

  static CartControllerState of(BuildContext context) {
    final result =
    context.dependOnInheritedWidgetOfExactType<CartInherited>()!;
    return result.data;
  }
}

class CartControllerState extends State<CartController> {
  final List<Product> _addedToCartProducts = [];

  List<Product> get products => _addedToCartProducts;

  void addToCart(Product product) {

    if(!_addedToCartProducts.contains(product)) {
     // setState(() {
        _addedToCartProducts.add(product);
     // });
    }
  }

  @override
  Widget build(BuildContext context) {
    return CartInherited(
      data: this,
      child: widget.child,
    );
  }
}
