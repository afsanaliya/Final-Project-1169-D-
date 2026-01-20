import 'package:supabase_flutter/supabase_flutter.dart';

class OrderHistoryService {
  static final _db = Supabase.instance.client;

  static Future<List<Map<String, dynamic>>> fetchOrdersWithItems() async {
    final orders = await _db
        .from('orders')
        .select('id,total_amount,created_at')
        .order('id', ascending: false);

    final orderList = (orders as List).cast<Map<String, dynamic>>();
    final result = <Map<String, dynamic>>[];

    for (final o in orderList) {
      final orderId = o['id'] as int;
      final items = await _db
          .from('order_items')
          .select('name,price,quantity,total_price')
          .eq('order_id', orderId);

      result.add({
        'order': o,
        'items': (items as List).cast<Map<String, dynamic>>(),
      });
    }
    return result;
  }
}
