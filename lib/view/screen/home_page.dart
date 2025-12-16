
import 'package:mvvm/viewmodel/product_viewmodel.dart';
import 'package:provider/provider.dart';

import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _ProductViewState();
}

class _ProductViewState extends State<HomePage> {

  @override
  void initState() {
    super.initState();

    // Provider se JSON data load
    Future.microtask(() {
      Provider.of<ProductViewModel>(context, listen: false)
          .fetchProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Products", style: TextStyle(color: Colors.white),),
        actions: [
          TextButton(onPressed: (){

          }, child: Text('Logout',style: TextStyle(color: Colors.white,),),
          ),
        ],
        backgroundColor: Colors.red,
      ),
      body: Consumer<ProductViewModel>(
        builder: (context, vm, child) {

          // Loading state
          if (vm.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // Empty state
          if (vm.products.isEmpty) {
            return const Center(
              child: Text("No products found"),
            );
          }

          // Data list
          return ListView.builder(
            itemCount: vm.products.length,
            itemBuilder: (context, index) {
              final product = vm.products[index];

              return Card(
                margin: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 6),
                child: ListTile(
                  title: Text(product.name),
                  trailing: Text(
                    "₹ ${product.price}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}