class Plant {
  final String id;
  final String name;
  final String category;
  final double price;
  final String imageUrl;

  Plant({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.imageUrl,
  });

  factory Plant.fromFirestore(Map<String, dynamic> data, String id) {
    return Plant(
      id: id,
      name: data['name'] ?? 'Unknown plant',
      category: data['category'] ?? 'General',
      price: (data['price'] ?? '0').toDouble(),
      imageUrl: data['imageUrl'] ?? '',
    );
  }
}
