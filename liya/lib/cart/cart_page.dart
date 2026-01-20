import 'package:flutter/material.dart';
import 'package:liya/controllers/cart_controller.dart';
import 'package:liya/services/order_services.dart';
class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final cart = CartController.instance;

  @override
  Widget build(BuildContext context) {
  
    return cart.items.isEmpty
        ? const Center(
            child: Text(
              "Cart is empty",
              style: TextStyle(fontSize: 16),
            ),
          )
        : Column(
            children: [
              
              Expanded(
                child: ListView.builder(
                  itemCount: cart.items.length,
                  itemBuilder: (context, index) {
                    final item = cart.items[index];

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      child: ListTile(
                        title: Text(
                          item.name,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          "৳${item.price} x ${item.quantity} = ৳${item.totalPrice}",
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                           
                            IconButton(
                              icon: const Icon(Icons.remove),
                              onPressed: () {
                                setState(() => cart.decreaseQty(index));
                              },
                            ),

                          
                            IconButton(
                              icon: const Icon(Icons.add),
                              onPressed: () {
                                setState(() => cart.increaseQty(index));
                              },
                            ),

                            
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                setState(() => cart.removeItem(index));
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  border: Border(top: BorderSide(color: Colors.grey)),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Total Amount",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "৳${cart.totalAmount}",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () async {
                          try {
                            
                            await OrderService.placeOrder(cart);

                        
                            showDialog(
                              context: context,
                              builder: (_) => AlertDialog(
                                title: const Text("Success 🎉"),
                                content: const Text(
                                  "Purchase completed successfully",
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      cart.clearCart();
                                      Navigator.pop(context);
                                      setState(() {});
                                    },
                                    child: const Text("OK"),
                                  ),
                                ],
                              ),
                            );
                          } catch (e) {
                            showDialog(
                              context: context,
                              builder: (_) => AlertDialog(
                                title: const Text("Error"),
                                content: const Text(
                                  "Purchase failed. Please try again.",
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text("OK"),
                                  ),
                                ],
                              ),
                            );
                          }
                        },
                        child: const Text(
                          "Purchase",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
  }
}

