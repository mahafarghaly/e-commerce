import 'package:shopping_app/ui/screens/categories_screen.dart';
import 'package:shopping_app/ui/widgets/inherited/cart_controller.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return CartController(
      child: MaterialApp(
      debugShowCheckedModeBanner: false,
        home: const CategoriesScreen(),
      ),
    );
  }
}
