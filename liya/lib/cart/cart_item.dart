class CartItem {
  final String name;
  final int price;
  int quantity;

  CartItem({
    required this.name,
    required this.price,
    this.quantity = 1,
  });


  int get totalPrice => price * quantity;
}
