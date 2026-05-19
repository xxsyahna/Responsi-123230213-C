import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/cart_controller.dart';

class CartPage extends StatelessWidget {
  CartPage({super.key});

  final CartController cartC = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Cart')),
      body: Obx(() {
        if (cartC.cartItems.isEmpty) {
          return const Center(child: Text('Cart masih kosong'));
        }

        return Column(
          children: [
            // List Item Cart
            Expanded(
              child: ListView.builder(
                itemCount: cartC.cartItems.length,
                itemBuilder: (context, index) {
                  final item = cartC.cartItems[index];
                  return Card(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: ListTile(
                      title: Text(item.name,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text('ID: ${item.productId}'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove, color: Colors.red),
                            onPressed: () =>
                                cartC.updateQuantity(item.productId, -1),
                          ),
                          Text('${item.quantity}',
                              style: const TextStyle(fontSize: 16)),
                          IconButton(
                            icon: const Icon(Icons.add, color: Colors.green),
                            onPressed: () =>
                                cartC.updateQuantity(item.productId, 1),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Info Total Quantity
            Container(
              padding: const EdgeInsets.all(16),
              // ignore: deprecated_member_use
              color: Colors.deepPurple.withOpacity(0.1),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Total Quantity:',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('${cartC.totalQuantity} Item',
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple)),
                ],
              ),
            )
          ],
        );
      }),
    );
  }
}
