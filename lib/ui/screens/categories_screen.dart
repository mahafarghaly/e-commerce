import 'package:flutter/material.dart';

import '../widgets/cart_counter.dart';
import '../widgets/categories_list.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar:AppBar(
        title: Text("Categories"),
        actions: [
           CartCounter(),
          SizedBox(width: 16,)
        ],
      ) ,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: CategoriesList(),
      ),
    );
  }
}
