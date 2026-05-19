import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/product_controller.dart';
import 'detail_page.dart';
import 'cart_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final AuthController authC = Get.find();
  final ProductController productC = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text('Halo, ${authC.currentUsername}')),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Get.to(() => CartPage()),
          )
        ],
      ),
      body: Obx(() {
        if (productC.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (productC.productList.isEmpty) {
          return const Center(child: Text("Tidak ada data"));
        }

        return ListView.builder(
          itemCount: productC.productList.length,
          itemBuilder: (context, index) {
            final game = productC.productList[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ListTile(
                title: Text(game.name,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('ID: ${game.id}'),
                    Text('Released: ${game.released}'),
                    Text('Rating: ${game.rating}'),
                  ],
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Get.to(() => DetailPage(product: game));
                },
              ),
            );
          },
        );
      }),
    );
  }
}
