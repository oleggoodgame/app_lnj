class StoreEntity {
  final String id;
  final String name;
  final int price;
  final bool available;
  final int? discount;
  final String description;
  final String photoUrl;
  StoreEntity({
    required this.id,
    required this.name,
    required this.price,
    required this.available,
    this.discount,
    required this.description,
    required this.photoUrl,
  });
  // в майбутньому побавитись з артикулом, категоріями, тегом
  @override
  String toString() {
    return 'StoreModel(name: $name, price: $price, available: $available)';
  }
}
