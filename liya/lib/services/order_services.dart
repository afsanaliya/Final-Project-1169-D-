import 'package:liya/controllers/cart_controller.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


class OrderService {
  static final _db = Supabase.instance.client;

  static Future<void> placeOrder(CartController cart) async {
    final user = _db.auth.currentUser;
    if (user == null) throw Exception("Not logged in");

    final total = cart.totalAmount;

    final orderRow = await _db.from('orders').insert({
      'user_id': user.id,
      'total_amount': total,
    }).select('id').single();

    final orderId = orderRow['id'] as int;

    final itemsPayload = cart.items.map((it) {
      return {
        'order_id': orderId,
        'name': it.name,
        'price': it.price,
        'quantity': it.quantity,
        'total_price': it.totalPrice,
      };
    }).toList();

    if (itemsPayload.isNotEmpty) {
      await _db.from('order_items').insert(itemsPayload);
    }
  }
}
