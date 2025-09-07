import 'package:flutter/cupertino.dart';
import 'cart_controller.dart';

class CartInherited extends InheritedWidget {
  final CartControllerState data;

  const CartInherited({super.key, required this.data, required super.child});

  @override
  bool updateShouldNotify(CartInherited oldWidget) =>
      data.products.length != oldWidget.data.products.length;
}
