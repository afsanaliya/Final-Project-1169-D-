import 'package:flutter/material.dart';
import 'package:liya/services/order_history_services.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: OrderHistoryService.fetchOrdersWithItems(),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snap.hasError) {
          return const Center(child: Text("Failed to load purchase history"));
        }

        final rows = snap.data ?? [];

        if (rows.isEmpty) {
          return const Center(child: Text("No purchase history"));
        }

        return ListView.builder(
          itemCount: rows.length,
          itemBuilder: (context, index) {
            final order = rows[index]['order'] as Map<String, dynamic>;
            final items = rows[index]['items'] as List<Map<String, dynamic>>;
            final total = order['total_amount'] as int;

            return Card(
              margin: const EdgeInsets.all(12),
              child: ExpansionTile(
                title: Text(
                  "Order #${rows.length - index}  |  Total ৳$total",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                children: items.map((it) {
                  return ListTile(
                    title: Text(it['name'].toString()),
                    subtitle: Text(
                      "৳${it['price']} x ${it['quantity']} = ৳${it['total_price']}",
                    ),
                  );
                }).toList(),
              ),
            );
          },
        );
      },
    );
  }
}

