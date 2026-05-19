class CartItemModel {
  final String productId;
  final String name;
  int quantity;
  final String username; // Untuk membedakan cart tiap user

  CartItemModel({
    required this.productId,
    required this.name,
    required this.quantity,
    required this.username,
  });

  // Convert to Map untuk disimpan di SharedPreferences (JSON)
  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'name': name,
      'quantity': quantity,
      'username': username,
    };
  }

  // Convert dari Map ke Object
  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      productId: json['productId'],
      name: json['name'],
      quantity: json['quantity'],
      username: json['username'],
    );
  }
}
