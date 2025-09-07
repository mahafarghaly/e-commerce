import 'package:shopping_app/model/product.dart';
import 'package:shopping_app/ui/screens/cart_screen.dart';
import 'package:shopping_app/ui/widgets/product_item.dart';
import 'package:flutter/material.dart';

import 'inherited/cart_controller.dart';

class ProductList extends StatelessWidget {
  const ProductList({super.key, required this.products});

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: products.length,
      itemBuilder: (context, index) => InkWell(
        onTap: () {
          CartController.of(context).addToCart(products[index]);
          print(CartController.of(context).products.length);
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ShoppingCartScreen()),
          );
        },
        child: ProductItem(product: products[index]),
      ),
    );
  }
}
