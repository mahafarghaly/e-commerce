import 'package:shopping_app/model/product.dart';
import 'package:shopping_app/ui/screens/categories_screen.dart';
import 'package:shopping_app/ui/widgets/product_list.dart';
import 'package:flutter/material.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key,required this.products,required this.categoryName});
final List<Product> products;
final String categoryName;
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text(categoryName),
        leading:IconButton(onPressed: (){
          Navigator.pushReplacement(context, MaterialPageRoute(builder:(context)=>CategoriesScreen()));
        }, icon: Icon(Icons.arrow_back)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ProductList(products: products),
      ),
    );
  }
}
