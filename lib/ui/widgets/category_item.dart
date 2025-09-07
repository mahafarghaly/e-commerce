import 'package:flutter/material.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({super.key, required this.name});
final String name;
  @override
  Widget build(BuildContext context) {
    return  Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.blue,
            Colors.purple,
            Colors.pink,
          ],
        )

      ),
      child: Text(name,textAlign: TextAlign.center,style: TextStyle(
        color: Colors.white,fontSize: 22,fontWeight: FontWeight.bold
      ),),
    );
  }
}
