
class Medicine {
  final int id;
  final String badge;
  final String category;
  final String name;
  final int price;

  String image;

  Medicine({
    required this.id,
    required this.badge,
    required this.category,
    required this.name,
    required this.price,
    required this.image,
  });

  factory Medicine.fromJson(Map<String, dynamic> json) => Medicine(
    id: json['id'] as int,
    badge: json['badge'] as String,
    category: json['category'] as String,
    name: json['name'] as String,
    price: json['price'] as int,
    image: json['image'] as String
  );
}
