import 'package:flutter/material.dart';
import 'package:responsive/view/models/product_model.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 300
        ),
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
            padding: EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 120,
                color: Colors.indigo[100],
                child:const Center(
                  child: Icon(Icons.shopping_cart, size: 40,),
                ),
              ),
             const SizedBox(height: 9,),
              Text(product.name,
              style: const TextStyle(
                fontWeight: FontWeight.bold
              ),
              ),
              const SizedBox(height: 3,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
              Padding(
                padding: const EdgeInsets.only(left: 60),
                child: Text("${product.price} \$", style: TextStyle(color: Colors.indigo),),
              ),
               IconButton(
                      onPressed:(){
                      },
                      icon:const Icon(Icons.edit, color: Colors.indigo,))
                  ])
            ],
          ),
        ),
      ),
    );
  }
}
