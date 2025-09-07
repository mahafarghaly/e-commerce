import 'package:shopping_app/model/product.dart';
import 'package:flutter/material.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.purple.withOpacity(0.1),
      child: Row(
          children: [
            Image.network(product.image,height: 100,width: 100,fit: BoxFit.fill,),
            SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.name,style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),),
                Text("${product.price} \$",style: TextStyle(
                fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.white
                ),),

              ],
            )

      ]
      ),
    );
  }
}
