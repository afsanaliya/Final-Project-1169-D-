import 'package:liya/cart/cart_item.dart';

class CartController {
  static final CartController instance = CartController._internal();
  CartController._internal();

  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

 
  void addToCart(String name, int price) {
    final index = _items.indexWhere((item) => item.name == name);

    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(
        CartItem(
          name: name,
          price: price,
        ),
      );
    }
  }

  
  void increaseQty(int index) {
    _items[index].quantity++;
  }

  
  void decreaseQty(int index) {
    if (_items[index].quantity > 1) {
      _items[index].quantity--;
    }
  }

  
  void removeItem(int index) {
    _items.removeAt(index);
  }

 
  int get totalAmount {
    int total = 0;
    for (var item in _items) {
      total += item.totalPrice;
    }
    return total;
  }

  
  void clearCart() {
    _items.clear();
  }
}
