import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/product_cubit.dart';

class AddProductPage extends StatefulWidget {
  const AddProductPage({super.key});

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {

  final nameController = TextEditingController();
  final priceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            title: const Text("Add Product"),
            centerTitle: true,
        ),
    body: Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
    children: [
    const SizedBox(height: 30),

    const Icon(Icons.shopping_cart, size: 80, color: Colors.indigo),

    const SizedBox(height: 30),

    TextField(
    controller: nameController,
    decoration: const InputDecoration(
    labelText: "Product Name",
    border: OutlineInputBorder(),
    ),
    ),

    const SizedBox(height: 16),

      TextField(
        controller: priceController,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: const InputDecoration(
          labelText: "Price",
          border: OutlineInputBorder(),
        ),
      ),

      const SizedBox(height: 30),

    BlocConsumer<ProductCubit, ProductState>(
    listener: (context, state) {
    if (state is ProductLoaded) {
    Navigator.pop(context);
    }
    },
    builder: (context, state) {
      if (state is ProductLoading) {
        return const CircularProgressIndicator();
      }
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            final name = nameController.text;
            final price = double.tryParse(priceController.text) ?? 0;

            context.read<ProductCubit>().addProduct(name, price);

            Navigator.pop(context);
          },
          child: const Text("Add Product"),
        ),
      );
    })
    ],
    ),
    ),
    );
  }
}
