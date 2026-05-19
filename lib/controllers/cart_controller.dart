import 'dart:convert';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/cart_item_model.dart';
import 'auth_controller.dart';

class CartController extends GetxController {
  var cartItems = <CartItemModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadCart();
  }

  // Menghitung total quantity
  int get totalQuantity =>
      cartItems.fold(0, (sum, item) => sum + item.quantity);

  // Load data cart dari SharedPreferences berdasarkan username
  Future<void> loadCart() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? cartString = prefs.getString('cart_data');
    String currentUsername = Get.find<AuthController>().currentUsername.value;

    if (cartString != null) {
      List<dynamic> jsonList = jsonDecode(cartString);
      List<CartItemModel> allCarts = jsonList
          .map((e) => CartItemModel.fromJson(e))
          .toList();

      // Filter cart khusus untuk user yang sedang login
      cartItems.assignAll(
        allCarts.where((item) => item.username == currentUsername).toList(),
      );
    }
  }

  // Simpan seluruh cart (dari semua user) kembali ke SharedPreferences
  Future<void> saveCartGlobal(List<CartItemModel> updatedUserCart) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? cartString = prefs.getString('cart_data');
    String currentUsername = Get.find<AuthController>().currentUsername.value;

    List<CartItemModel> allCarts = [];
    if (cartString != null) {
      List<dynamic> jsonList = jsonDecode(cartString);
      allCarts = jsonList.map((e) => CartItemModel.fromJson(e)).toList();
    }

    // Hapus data cart user saat ini di global list, lalu ganti dengan yang baru
    allCarts.removeWhere((item) => item.username == currentUsername);
    allCarts.addAll(updatedUserCart);

    // Simpan kembali
    List<Map<String, dynamic>> jsonToSave = allCarts
        .map((e) => e.toJson())
        .toList();
    await prefs.setString('cart_data', jsonEncode(jsonToSave));
  }

  void addToCart(String productId, String name, int quantity) async {
    String currentUsername = Get.find<AuthController>().currentUsername.value;

    // Cek apakah item sudah ada di cart
    int existingIndex = cartItems.indexWhere(
      (item) => item.productId == productId,
    );

    if (existingIndex >= 0) {
      cartItems[existingIndex].quantity += quantity;
      cartItems.refresh(); // Beritahu GetX ada perubahan
    } else {
      cartItems.add(
        CartItemModel(
          productId: productId,
          name: name,
          quantity: quantity,
          username: currentUsername,
        ),
      );
    }

    await saveCartGlobal(cartItems);
    Get.snackbar('Sukses', '$name berhasil ditambahkan ke Cart');
    Get.back(); // Kembali ke Home Page
  }

  void updateQuantity(String productId, int delta) async {
    int index = cartItems.indexWhere((item) => item.productId == productId);
    if (index >= 0) {
      cartItems[index].quantity += delta;
      if (cartItems[index].quantity < 1) {
        cartItems.removeAt(index); // Hapus jika quantity 0
      }
      cartItems.refresh();
      await saveCartGlobal(cartItems);
    }
  }
}
