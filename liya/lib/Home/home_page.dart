
import 'package:flutter/material.dart';
import 'package:liya/Home/medicine.dart';
import 'package:liya/services/medicine_service.dart';
import '../../widgets/medicine_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
  
    return Padding(
      padding: const EdgeInsets.all(12),
      child: FutureBuilder<List<Medicine>>(
        future: MedicineService.fetchMedicines(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snap.hasError) {
            return const Center(child: Text("Failed to load products"));
          }

          final meds = snap.data ?? [];
          if (meds.isEmpty) {
            return const Center(child: Text("No products found"));
          }

          return GridView.count(
            crossAxisCount: 4, 
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.95,
            children: meds.map((m) {
              return MedicineCard(
                badge: m.badge,
                category: m.category,
                name: m.name,
                price: m.price.toString(), 
                 image: m.image,
              );
            }).toList(),
          );
        },
      ),
    );
  }
}


