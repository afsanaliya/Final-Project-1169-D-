
import 'package:liya/Home/medicine.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


class MedicineService {
  static final _db = Supabase.instance.client;

  static Future<List<Medicine>> fetchMedicines() async {
    final res = await _db
        .from('medicines')
        .select('id,badge,category,name,price,image')
        .order('id', ascending: true);

    final list = (res as List).cast<Map<String, dynamic>>();
    return list.map(Medicine.fromJson).toList();
  }
}
